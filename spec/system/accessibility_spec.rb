# frozen_string_literal: true

# Ported from spec/features/accessibility_spec.rb in the Rails app, which
# required the `axe-rspec` gem for its `be_axe_clean` matcher. That gem is
# *not* in this app's Gemfile -- there is no rendered page for it to audit
# yet (no actions, views, templates, or routes), so adding it now would be
# premature. Add `gem "axe-rspec"` (and a JS Capybara driver) once the
# views this exercises actually exist, then un-pend these.
RSpec.describe "accessibility", :db, type: :feature, js: true do
  context "series listing page" do
    before do
      pending "no routes/views exist yet, and axe-rspec isn't in the Gemfile yet"
      visit "/"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end

  context "list of papers" do
    before do
      pending "no routes/views exist yet, and axe-rspec isn't in the Gemfile yet"
      visit "/series/2"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end

  context "adding a new series" do
    before do
      pending "no auth layer, routes/views exist yet, and axe-rspec isn't in the Gemfile yet"
      sign_in Factory[:user, role: "admin"]
      visit "/series/new"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end
end
