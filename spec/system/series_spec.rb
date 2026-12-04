# frozen_string_literal: true

# Ported from spec/features/series_spec.rb in the Rails app. See
# spec/system/archives_spec.rb's header comment for why every example here
# is `pending`: only the model layer exists so far, not actions, views,
# templates, or routes.
RSpec.describe "Series", :db, type: :feature do
  let(:series) do
    RepecwpHanami::Repos::SeriesRepo.new.create(
      name: "Working Papers",
      provider_name: "Princeton University Department of Economics",
      provider_homepage: "https://economics.princeton.edu",
      provider_institution: "Princeton University",
      maintainer_name: "Econ IT",
      maintainer_email: "econ-it@princeton.edu",
      series_type: "ReDIF-Paper",
      handle: "wp",
      sectionurlid: "wp",
      base_url: "https://www.princeton.edu/repec/wp/",
      pri_handle: "pu"
    )
  end

  describe "index" do
    it "lists every series, with its paper count, to a guest" do
      pending "no Actions::Series::Index / Views::Series::Index exist yet"

      series
      paper_repo = RepecwpHanami::Repos::PaperRepo.new
      paper_repo.create(series_id: series.id, title: "Paper One")
      paper_repo.create(series_id: series.id, title: "Paper Two")
      visit "/series"

      expect(page).to have_content("Working Papers")
      expect(page).to have_content("Princeton University")
      expect(page).to have_content("2") # paper count column
      expect(page).not_to have_link("Add New Series")
    end

    it "shows the add-series link to a signed-in admin" do
      pending "no auth layer (Warden/OmniAuth) or Actions::Series::Index exist yet"

      sign_in Factory[:user, role: "admin"]
      visit "/series"

      expect(page).to have_link("Add New Series")
    end
  end

  describe "show" do
    it "shows every one of a series' displayed fields, and its attached papers, to a guest" do
      pending "no Actions::Series::Show / Views::Series::Show exist yet"

      paper = RepecwpHanami::Repos::PaperRepo.new.create(
        series_id: series.id,
        title: "A Working Paper",
        papernumber: "001",
        url: "https://www.princeton.edu/repec/wp/001.pdf"
      )
      visit "/series/#{series.id}"

      expect(page).to have_content("Working Papers")
      expect(page).to have_content("Princeton University")
      expect(page).to have_link("https://economics.princeton.edu", href: "https://economics.princeton.edu")
      expect(page).to have_content("wp") # handle ("Section ID")
      expect(page).to have_content("pu") # pri_handle ("Princeton Handle")
      expect(page).to have_content("1 Attached Papers")
      expect(page).to have_content(paper.title)
      expect(page).to have_link(paper.papernumber, href: paper.url)
      expect(page).not_to have_link("Edit Series")
      expect(page).not_to have_link("Add New Paper")
    end

    it "shows admin-only edit/add-paper links to a signed-in admin" do
      pending "no auth layer (Warden/OmniAuth) or Actions::Series::Show exist yet"

      sign_in Factory[:user, role: "admin"]
      visit "/series/#{series.id}"

      expect(page).to have_link("Edit Series")
      expect(page).to have_link("Add New Paper")
    end
  end

  describe "creating a series" do
    it "redirects a guest to the homepage instead of the new-series form" do
      pending "no Actions::Series::New or root route exist yet"

      visit "/series/new"

      expect(page).to have_current_path("/")
    end

    it "lets any signed-in user create a series with every permitted field filled in, not just an admin" do
      pending "no auth layer, Actions::Series::New/Create, or views/forms exist yet"

      sign_in Factory[:user, role: "reader"]
      visit "/series/new"

      # pri_handle and base_url aren't here: the Rails series_params didn't
      # permit either one, so the form had no fields for them at all.
      fill_in "Name", with: "New Series"
      fill_in "Provider name", with: "New University Department"
      fill_in "Provider homepage", with: "https://example.org"
      fill_in "Provider institution", with: "New University"
      fill_in "Maintainer name", with: "New IT"
      fill_in "Maintainer email", with: "it@example.org"
      fill_in "Series type", with: "ReDIF-Paper"
      fill_in "Handle", with: "newseries"
      fill_in "Sectionurlid", with: "newseries"
      click_button "Create Series"

      expect(page).to have_content("Series was successfully created")
      expect(page).to have_content("Title New Series")
      expect(page).to have_content("Provider Homepage https://example.org")
      expect(page).to have_content("Provider Institution New University")
      expect(page).to have_content("Section ID newseries")
    end
  end

  describe "editing a series" do
    it "renders a blank edit page for a signed-in non-admin -- the request isn't blocked, only the form" do
      pending "no auth layer or Actions::Series::Edit exist yet"

      sign_in Factory[:user, role: "reader"]
      visit "/series/#{series.id}/edit"
      expect(page).to have_content("Editing Series")
      expect(page).not_to have_field("Name")
    end

    it "lets an admin edit a series" do
      pending "no auth layer or Actions::Series::Edit/Update exist yet"

      sign_in Factory[:user, role: "admin"]
      visit "/series/#{series.id}/edit"
      expect(page).to have_content("Editing Series")
      fill_in "Name", with: "Renamed Series"
      click_button "Update Series"

      expect(page).to have_content("Series was successfully updated")
      expect(page).to have_content("Title Renamed Series")
    end
  end
end
