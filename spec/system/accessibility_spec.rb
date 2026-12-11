# frozen_string_literal: true

# Copied from the Rails app's spec/features/accessibility_spec.rb, converted
# to Hanami/RSpec syntax (dropped `require 'rails_helper'`, which Hanami has
# no equivalent of - spec_helper.rb is auto-required via .rspec instead).
#
# The Rails original hardcoded `/series/2`, relying on `db/seeds.rb` (or
# leftover data from an earlier spec) having put a series at that id - there
# was no CI workflow running this suite to have ever caught that. With
# per-example db cleaning (see spec/support/db/cleaning.rb), the Hanami test
# DB is empty at the start of every example, so this needs its own series -
# added as `let!(:series)` below and visited via `series_path(series)`
# instead of the hardcoded id.
require "axe-rspec"

RSpec.describe "accessibility", type: :feature, js: true do
  let!(:series) do
    RepecwpHanami::Repos::SeriesRepo.new.create(name: "Working Papers", sectionurlid: "wp", base_url: "https://example.org/wp/")
  end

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
      visit series_path(series)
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
