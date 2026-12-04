# frozen_string_literal: true

require "warden/test/helpers"

# Replaces the Rails app's `spec/support/authentication.rb`, which stubbed
# ApplicationController#session with a fake OmniAuth session hash. There's
# no real OmniAuth provider wired up here (see config/app.rb), only Warden
# itself -- so `sign_in` drives it the same way `Warden::Test::Helpers`
# drives any Warden app: queue a `set_user` for the next request, which
# Warden::Manager picks up and stores in the session exactly as a real
# login would.
RSpec.configure do |config|
  config.include Warden::Test::Helpers, type: :feature

  config.before(:each, type: :feature) { Warden.test_mode! }
  config.after(:each, type: :feature) { Warden.test_reset! }
end

def sign_in(user)
  # `Factory[:user, ...]` returns a generic `ROM::Struct::User` built by
  # rom-factory itself, not our custom `RepecwpHanami::Structs::User` --
  # it has the right attributes (so `.uid` works) but not `#admin?`,
  # which every real request's `current_user` needs (it comes from
  # `UserRepo#find_by_uid` via Warden's `serialize_from_session`, see
  # config/app.rb). Re-fetch through the same repo so `login_as` stores
  # the same kind of struct a real login would.
  login_as(RepecwpHanami::Repos::UserRepo.new.find_by_uid(user.uid), scope: :default)
end
