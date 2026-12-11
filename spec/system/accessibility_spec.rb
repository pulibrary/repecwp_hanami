# frozen_string_literal: true

# Copied from the Rails app's spec/features/accessibility_spec.rb, converted
# to Hanami/RSpec syntax (dropped `require 'rails_helper'`, which Hanami has
# no equivalent of - spec_helper.rb is auto-required via .rspec instead).
#
# `require 'axe-rspec'` is dropped too: that gem isn't in this app's Gemfile
# yet, so requiring it would fail to even load the file. `be_axe_clean` below
# is therefore undefined until axe-rspec is added.
#
# Marked `pending` as a whole: none of `/`, `/series/2`, `/series/new`,
# `sign_in`, or FactoryBot's `:princeton_admin` exist on the Hanami side yet
# (no routes/actions/views, no auth, no factories). Un-pend once those layers
# are ported and axe-rspec is added to the Gemfile.
RSpec.describe "accessibility", type: :feature, js: true, pending: "routes/actions/views, auth, and axe-rspec aren't ported yet" do
  context "series listing page" do
    before do
      visit '/'
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end

  context "list of papers" do
    before do
      visit '/series/2'
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end

  context "adding a new series" do
    before do
      sign_in FactoryBot.create(:princeton_admin)
      visit '/series/new'
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end
end
