# frozen_string_literal: true

# Covers the legacy per-series `pri_handle` RDF route
# (Actions::Series::PapersRdf, config/routes.rb's
# "/:pri_handle/:pri_handle2.rdf"), ported from the Rails app's
# `get "#{ser.pri_handle}/#{ser.pri_handle}", to: 'series#show', id:
# ser.id, format: true` route hack + `series/show.rdf.erb`. No
# equivalent Rails spec exists to port from -- the source app never
# tested this route either.
RSpec.describe "Series pri_handle RDF", :db, type: :request do
  let!(:series) do
    RepecwpHanami::Repos::SeriesRepo.new.create(
      name: "Working Papers", handle: "wp", sectionurlid: "wp",
      base_url: "https://www.princeton.edu/repec/wp/", pri_handle: "pu"
    )
  end

  let!(:paper) do
    RepecwpHanami::Repos::PaperRepo.new.create(
      series_id: series.id,
      title: "A Working Paper",
      author1first: "Jane", author1mid: "Q", author1last: "Doe", author1workplace: "Princeton University",
      abstract: "This paper studies something important.",
      creationdate: "2026-01-01",
      papernumber: "001",
      url: "https://www.princeton.edu/repec/wp/001.pdf",
      filefunction: "application/pdf",
      jel: "D01, E52",
      keywords: "monetary policy, inflation",
      wpid: 42
    )
  end

  it "renders every paper in the series as ReDIF-Paper entries" do
    get "/pu/pu.rdf"

    expect(last_response.status).to be(200)
    expect(last_response.headers["Content-Type"]).to eq("text/plain")
    expect(last_response.body).to include("Template-Type: ReDIF-Paper 1.0")
    expect(last_response.body).to include("Author-Name: Jane Q Doe")
    expect(last_response.body).to include("Author-X-Name-First: Jane")
    expect(last_response.body).to include("Author-X-Name-Last: Doe")
    expect(last_response.body).to include("Author-Workplace-Name: Princeton University")
    expect(last_response.body).to include("Title: A Working Paper")
    expect(last_response.body).to include("Abstract: This paper studies something important.")
    expect(last_response.body).to include("Creation-Date: 2026-01-01")
    expect(last_response.body).to include("File-URL: https://www.princeton.edu/repec/wp/001.pdf")
    expect(last_response.body).to include("File-Function: application/pdf")
    expect(last_response.body).to include("Number: 42")
    expect(last_response.body).to include("Classification-JEL: D01, E52")
    expect(last_response.body).to include("Keywords: monetary policy, inflation")
    expect(last_response.body).to include("Handle: wp:001")
  end

  it "omits blank optional fields rather than rendering them empty" do
    RepecwpHanami::Repos::PaperRepo.new.create(
      series_id: series.id,
      title: "A Minimal Paper",
      papernumber: "002",
      wpid: 43
    )

    get "/pu/pu.rdf"

    minimal_entry = last_response.body.split("Template-Type: ReDIF-Paper 1.0").find { |entry| entry.include?("A Minimal Paper") }

    expect(minimal_entry).not_to include("Abstract:")
    expect(minimal_entry).not_to include("File-Function:")
    expect(minimal_entry).not_to include("Classification-JEL:")
    expect(minimal_entry).not_to include("Keywords:")
    expect(minimal_entry).to include("Handle: wp:002")
  end

  it "404s when the two path segments don't match" do
    get "/pu/other.rdf"

    expect(last_response.status).to be(404)
  end

  it "404s when no series has that pri_handle" do
    get "/nonexistent/nonexistent.rdf"

    expect(last_response.status).to be(404)
  end
end
