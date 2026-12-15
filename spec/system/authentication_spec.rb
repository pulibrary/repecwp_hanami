# frozen_string_literal: true

# No feature-spec coverage existed anywhere, on either side, for the real
# login/logout flow itself (app/actions/omniauth_callbacks/{entra_id,
# failure}.rb, app/actions/logout/logout.rb) - every other system spec signs
# in via the test-only /__test__/sign_in backdoor
# (spec/support/authentication.rb), which exists specifically because this
# flow can't be driven through a real Microsoft login page in a test
# environment with no real Azure credentials (see config/app.rb /
# app/views/context.rb's comments on why).
#
# OmniAuth's own `OmniAuth.config.test_mode` (not this app's test-only
# backdoor) is what makes it possible to exercise the *real* actions here
# instead: with it enabled, `OmniAuth::Builder`'s middleware still runs the
# real CSRF check (`OmniAuth::AuthenticityTokenProtection`) and still
# redirects through the real request/callback dance, but substitutes
# `OmniAuth.config.mock_auth[:entra_id]` for the real Microsoft exchange -
# so clicking the real "Login" link drives the real
# `OmniauthCallbacks::EntraId`/`OmniauthCallbacks::Failure` actions
# end-to-end, including the real `UserRepo#from_omniauth` lookup, exactly as
# a real login would, without needing real credentials.
RSpec.describe "authentication", type: :feature, js: true do
  around do |example|
    OmniAuth.config.test_mode = true
    example.run
  ensure
    OmniAuth.config.test_mode = false
    OmniAuth.config.mock_auth[:entra_id] = nil
  end

  # `uid` here is what `OmniauthCallbacks::EntraId` derives from Entra ID's
  # `unique_name` claim (the part before "@princeton.edu"), not an arbitrary
  # string - see that action's comment.
  def mock_entra_id_auth(uid)
    OmniAuth.config.mock_auth[:entra_id] = OmniAuth::AuthHash.new(
      provider: "entra_id",
      uid: uid,
      extra: {raw_info: {unique_name: "#{uid}@princeton.edu"}}
    )
  end

  describe "logging in" do
    it "signs in a user already provisioned in the users table, via the real Login link" do
      FactoryBot.create(:princeton_admin, provider: "entra_id", uid: "alovelace")
      mock_entra_id_auth("alovelace")

      visit root_path
      expect(page).to have_link("Login")
      expect(page).not_to have_link("Logout alovelace")

      click_link "Login"

      expect(page).to have_content("Successfully authenticated from your Princeton account")
      expect(page).to have_link("Logout alovelace")
      expect(page).not_to have_link("Login")
    end

    it "rejects a real Entra ID account with no matching provisioned user" do
      mock_entra_id_auth("someone-not-provisioned")

      visit root_path
      click_link "Login"

      expect(page).to have_content("You are not authorized to manage this application")
      expect(page).to have_link("Login")
    end

    it "flashes a message and returns to the homepage when a browser lands on OmniAuth's own failure redirect" do
      # A real strategy failure (CSRF rejected, provider timeout, user
      # cancelled consent) sends the browser here via OmniAuth's own
      # `OmniAuth::FailureEndpoint#redirect_to_failure` - visited directly
      # rather than forced through `OmniAuth.config.mock_auth[:entra_id] =
      # :invalid_credentials`, since triggering that through this spec's
      # real Puma-backed Selenium session raises instead of redirecting
      # (OmniAuth only redirects when `ENV['RACK_ENV']` is outside its
      # `failure_raise_out_environments` list, and Puma's own default
      # environment handling sets that variable once its server has
      # started) - an artifact of how this harness runs `js: true` specs,
      # not of the app's own logic.
      visit "/auth/failure?message=invalid_credentials"

      expect(page).to have_current_path("/")
      expect(page).to have_content('Could not authenticate you: "invalid_credentials"')
      expect(page).to have_link("Login")
    end
  end

  describe "logging out" do
    it "signs a user out via the real Logout link" do
      user = FactoryBot.create(:princeton_admin)
      sign_in user
      visit root_path
      expect(page).to have_link("Logout #{user.uid}")

      click_link "Logout #{user.uid}"

      expect(page).to have_link("Login")
      expect(page).not_to have_link("Logout #{user.uid}")
    end
  end
end
