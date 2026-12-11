# frozen_string_literal: true

# Copied from the Rails app's spec/features/rdf_files_menu_spec.rb, converted
# to Hanami/RSpec syntax (dropped `require 'rails_helper'`, which Hanami has
# no equivalent of - spec_helper.rb is auto-required via .rspec instead).
#
# Marked `pending` as a whole: `root_path`/`archives_path`, the `/priarch.rdf`
# and `/priseri.rdf` routes/actions, the `pul-assets/_menu` view, and the bare
# `Archive`/`Series` models (now `RepecwpHanami::Repos::{Archive,Series}Repo` /
# `RepecwpHanami::Structs::{Archive,Series}`) have no Hanami equivalent yet.
# Un-pend once those exist.
#
# End-to-end coverage for the "RDF Files" menu
# (app/views/pul-assets/_menu.html.erb): a real browser click through the
# lux-menu-bar submenu into each RDF endpoint. The request spec
# (spec/requests/rdf_files_menu_spec.rb) and routing spec
# (spec/routing/rdf_files_menu_routing_spec.rb) already cover the raw
# HTTP/routing layer; this covers that a guest can actually find and use the
# menu in the rendered page. "RDF Files" is a submenu toggle button -- its
# links aren't visible/clickable until it's opened.
RSpec.describe "RDF Files menu", type: :feature, js: true, pending: "RDF actions/routes and the pul-assets menu view aren't ported yet" do
  let!(:archive) do
    Archive.create!(
      handle: "RePEc:pu",
      name: "Princeton Economics",
      maintainer_email: "econ@princeton.edu",
      description: "The RePEc archive for Princeton's economics department.",
      url: "https://www.princeton.edu/repec/pu"
    )
  end

  let!(:series) do
    Series.create!(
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
    visit root_path

    expect(page).to have_button("RDF Files")
    expect(page).not_to have_link("Archive Description")
    expect(page).not_to have_link("Series Listings")

    click_button "RDF Files"

    expect(page).to have_link("Archive Description", href: "/priarch.rdf")
    expect(page).to have_link("Series Listings", href: "/priseri.rdf")
  end

  it "navigates to the Archive Description RDF file" do
    visit root_path
    click_button "RDF Files"
    click_link "Archive Description"

    expect(page).to have_current_path("/priarch.rdf")
    expect(page).to have_content("Template-type: ReDIF-Archive 1.0")
    expect(page).to have_content("Handle: RePEc:pu")
    expect(page).to have_content("Name: Princeton Economics")
  end

  it "navigates to the Series Listings RDF file" do
    visit root_path
    click_button "RDF Files"
    click_link "Series Listings"

    expect(page).to have_current_path("/priseri.rdf")
    expect(page).to have_content("Template-type: ReDIF-Series 1.0")
    expect(page).to have_content("Name: Working Papers")
    expect(page).to have_content("Handle: wp")
  end

  it "is reachable from a non-root page too" do
    visit archives_path
    click_button "RDF Files"
    click_link "Series Listings"

    expect(page).to have_current_path("/priseri.rdf")
    expect(page).to have_content("Name: Working Papers")
  end
end
