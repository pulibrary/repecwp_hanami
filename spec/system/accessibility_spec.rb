# frozen_string_literal: true

# Ported from spec/features/accessibility_spec.rb in the Rails app, which
# required the `axe-rspec` gem for its `be_axe_clean` matcher. That gem is
# still *not* in this app's Gemfile; the pages it would audit (series
# index, papers index, the new-series form) do exist and render now, so
# adding `gem "axe-rspec"` (and a JS Capybara driver, since these are
# `js: true`) is the only remaining blocker -- then un-pend these.
RSpec.describe "accessibility", :db, type: :feature, js: true do
  context "series listing page" do
    before do
      pending "needs axe-rspec in the Gemfile and a JS Capybara driver"
      visit "/"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end

  context "list of papers" do
    before do
      pending "needs axe-rspec in the Gemfile and a JS Capybara driver"
      visit "/series/2"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end

  context "adding a new series" do
    before do
      pending "needs axe-rspec in the Gemfile and a JS Capybara driver"
      sign_in Factory[:user, role: "admin"]
      visit "/series/new"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end
end
