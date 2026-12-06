# frozen_string_literal: true

require "axe-rspec"

# Ported from spec/features/accessibility_spec.rb in the Rails app, which
# required the `axe-core-rspec` gem (which provides `require
# "axe-rspec"`) for its `be_axe_clean` matcher. The Rails source visited
# the hardcoded path "/series/2" with no series set up to have that id --
# relying on leftover seed/dev data outside the spec itself. Hanami's
# specs run against a clean `:db`-cleaned database (see
# spec/support/db/cleaning.rb), so that id never exists here; visit a
# series this spec creates itself instead, which audits the same "list of
# papers" (series show) page without that fragility.
RSpec.describe "accessibility", :db, type: :feature, js: true do
  context "series listing page" do
    before do
      visit "/"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end

  context "list of papers" do
    let!(:series) do
      RepecwpHanami::Repos::SeriesRepo.new.create(
        name: "Working Papers", handle: "wp", provider_homepage: "https://example.org"
      )
    end

    before do
      visit "/series/#{series.id}"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end

  context "adding a new series" do
    before do
      sign_in Factory[:user, role: "admin"]
      visit "/series/new"
    end

    it "complies with wcag" do
      expect(page).to be_axe_clean
        .according_to(:wcag2a, :wcag2aa, :wcag21a, :wcag21aa)
    end
  end
end
