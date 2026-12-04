# frozen_string_literal: true

# Ported from spec/features/rdf_files_menu_spec.rb in the Rails app. See
# spec/system/archives_spec.rb's header comment for why every example here
# is `pending`: only the model layer exists so far, not actions, views,
# templates, or routes -- including the "RDF Files" menu partial and the
# legacy /priarch.rdf and /priseri.rdf routes themselves.
RSpec.describe "RDF Files menu", :db, type: :feature, js: true do
  let!(:archive) do
    RepecwpHanami::Repos::ArchiveRepo.new.create(
      handle: "RePEc:pu",
      name: "Princeton Economics",
      maintainer_email: "econ@princeton.edu",
      description: "The RePEc archive for Princeton's economics department.",
      url: "https://www.princeton.edu/repec/pu"
    )
  end

  let!(:series) do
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

  it "is available to a guest, with no sign in required" do
    pending "no layout/menu partial, routes, or JS driver exist yet"

    visit "/"

    expect(page).to have_button("RDF Files")
    expect(page).not_to have_link("Archive Description")
    expect(page).not_to have_link("Series Listings")

    click_button "RDF Files"

    expect(page).to have_link("Archive Description", href: "/priarch.rdf")
    expect(page).to have_link("Series Listings", href: "/priseri.rdf")
  end

  it "navigates to the Archive Description RDF file" do
    pending "no layout/menu partial, /priarch.rdf route, or JS driver exist yet"

    visit "/"
    click_button "RDF Files"
    click_link "Archive Description"

    expect(page).to have_current_path("/priarch.rdf")
    expect(page).to have_content("Template-type: ReDIF-Archive 1.0")
    expect(page).to have_content("Handle: RePEc:pu")
    expect(page).to have_content("Name: Princeton Economics")
  end

  it "navigates to the Series Listings RDF file" do
    pending "no layout/menu partial, /priseri.rdf route, or JS driver exist yet"

    visit "/"
    click_button "RDF Files"
    click_link "Series Listings"

    expect(page).to have_current_path("/priseri.rdf")
    expect(page).to have_content("Template-type: ReDIF-Series 1.0")
    expect(page).to have_content("Name: Working Papers")
    expect(page).to have_content("Handle: wp")
  end

  it "is reachable from a non-root page too" do
    pending "no layout/menu partial, Actions::Archives::Index, or JS driver exist yet"

    visit "/archives"
    click_button "RDF Files"
    click_link "Series Listings"

    expect(page).to have_current_path("/priseri.rdf")
    expect(page).to have_content("Name: Working Papers")
  end
end
