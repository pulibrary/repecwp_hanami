# frozen_string_literal: true

# Ported from spec/features/papers_spec.rb in the Rails app. See
# spec/system/archives_spec.rb's header comment for why every example here
# is `pending`: only the model layer exists so far, not actions, views,
# templates, or routes.
RSpec.describe "Papers", :db, type: :feature do
  let(:series) do
    RepecwpHanami::Repos::SeriesRepo.new.create(
      name: "Working Papers", sectionurlid: "wp", base_url: "https://www.princeton.edu/repec/wp/"
    )
  end
  let(:paper) do
    RepecwpHanami::Repos::PaperRepo.new.create(
      series_id: series.id,
      title: "A Working Paper",
      author1first: "Jane", author1mid: "Q", author1last: "Doe", author1workplace: "Princeton University",
      author2first: "John", author2mid: nil, author2last: "Roe", author2workplace: "Harvard University",
      abstract: "This paper studies something important.",
      creationdate: "2026-01-01",
      sectionurlid: "wp",
      papernumber: "001",
      url: "https://www.princeton.edu/repec/wp/001.pdf",
      filefunction: "application/pdf",
      jel: "D01, E52",
      keywords: "monetary policy, inflation",
      suppress: false,
      wpid: 42
    )
  end

  describe "index" do
    it "redirects a guest to the homepage instead of the papers list" do
      pending "no Actions::Papers::Index or root route exist yet"

      visit "/papers"

      expect(page).to have_current_path("/")
    end

    it "lists every paper, with working Edit/Destroy links, to any signed-in user" do
      pending "no auth layer, Actions::Papers::Index, or views exist yet"

      paper
      sign_in Factory[:user, role: "reader"]
      visit "/papers"

      expect(page).to have_content("A Working Paper")
      expect(page).to have_link("Edit")
      expect(page).to have_link("Destroy")
    end
  end

  describe "show" do
    it "shows every one of a paper's fields to a guest, with no edit link" do
      pending "no Actions::Papers::Show / Views::Papers::Show exist yet"

      visit "/papers/#{paper.id}"

      expect(page).to have_content("A Working Paper")
      expect(page).to have_content("Jane")
      expect(page).to have_content("Doe")
      expect(page).to have_content("Princeton University")
      expect(page).to have_content("John")
      expect(page).to have_content("Roe")
      expect(page).to have_content("Harvard University")
      expect(page).to have_content("This paper studies something important.")
      expect(page).to have_content("2026-01-01")
      expect(page).to have_content("001")
      expect(page).to have_content("https://www.princeton.edu/repec/wp/001.pdf")
      expect(page).to have_content("application/pdf")
      expect(page).to have_content("D01, E52")
      expect(page).to have_content("monetary policy, inflation")
      expect(page).to have_content("false") # suppress
      expect(page).to have_content(series.id.to_s) # @paper.series_id is shown raw, not the series' name
      expect(page).not_to have_link("Edit")
    end

    it "shows the edit link to a signed-in admin" do
      pending "no auth layer (Warden/OmniAuth) or Actions::Papers::Show exist yet"

      sign_in Factory[:user, role: "admin"]
      visit "/papers/#{paper.id}"

      expect(page).to have_link("Edit")
    end
  end

  describe "creating a paper" do
    it "redirects a guest to the homepage instead of the new-paper form" do
      pending "no Actions::Papers::New or root route exist yet"

      visit "/papers/new"

      expect(page).to have_current_path("/")
    end

    it "lets any signed-in user create a paper with every field filled in, not just an admin" do
      pending "no auth layer, Actions::Papers::New/Create, or views/forms exist yet"

      series # belongs_to :series requires presence -- the form picks it by sectionurlid
      sign_in Factory[:user, role: "reader"]
      visit "/papers/new"

      fill_in "Title", with: "New Paper"
      fill_in "Author1first", with: "Ada"
      fill_in "Author1mid", with: "L"
      fill_in "Author1last", with: "Lovelace"
      fill_in "Author1workplace", with: "Analytical Engine Society"
      fill_in "Author2first", with: "Alan"
      fill_in "Author2last", with: "Turing"
      fill_in "Author2workplace", with: "Bletchley Park"
      fill_in "Abstract", with: "An abstract describing the new paper."
      fill_in "Creationdate", with: "2026-02-01"
      fill_in "Sectionurlid", with: "wp"
      fill_in "Papernumber", with: "002"
      fill_in "Url", with: "https://www.princeton.edu/repec/wp/002.pdf"
      fill_in "Filefunction", with: "application/pdf"
      fill_in "Jel", with: "C01, D80"
      fill_in "Keywords", with: "computation, cryptography"
      check "Suppress"
      select series.sectionurlid, from: "Series"
      click_button "Create Paper"

      expect(page).to have_content("Paper was successfully created")
      expect(page).to have_content("Title New Paper")
      expect(page).to have_content("Author(s) Ada L Lovelace Ada Lovelace (Analytical Engine Society) Alan Turing Alan Turing (Bletchley Park)")
      expect(page).to have_content("Abstract An abstract describing the new paper.")
      expect(page).to have_content("https://www.princeton.edu/repec/wp/002.pdf")
      expect(page).to have_content("Jel C01, D80")
      expect(page).to have_content("Keyword(s) computation, cryptography")
      expect(page).to have_content("Suppress true") # suppress
      expect(page).to have_content("Series #{series.id}") # @paper.series_id is shown raw, not the series' name
    end
  end

  describe "editing a paper" do
    it "renders a blank edit page for a signed-in non-admin -- the form itself is admin-gated" do
      pending "no auth layer or Actions::Papers::Edit exist yet"

      sign_in Factory[:user, role: "reader"]
      visit "/papers/#{paper.id}/edit"
      expect(page).to have_content("Editing Paper")
      expect(page).not_to have_field("Title")
      expect(page).not_to have_button("Update Paper")
    end

    it "lets an admin edit a paper" do
      pending "no auth layer or Actions::Papers::Edit/Update exist yet"

      sign_in Factory[:user, role: "admin"]
      visit "/papers/#{paper.id}/edit"
      expect(page).to have_content("Editing Paper")
      fill_in "Title", with: "Renamed Paper"
      click_button "Update Paper"

      expect(page).to have_content("Paper was successfully updated")
      expect(page).to have_content("Title Renamed Paper")
    end
  end

  describe "destroying a paper", js: true do
    it "lets any signed-in user destroy a paper straight from the index" do
      pending "no auth layer, Actions::Papers::Index/Destroy, or JS driver exist yet"

      paper
      sign_in Factory[:user, role: "admin"]
      visit "/papers"
      accept_confirm do
        click_on "Destroy"
      end
      expect(page).to have_content("Paper was successfully destroyed")
      expect(page).not_to have_content("A Working Paper")
    end
  end
end
