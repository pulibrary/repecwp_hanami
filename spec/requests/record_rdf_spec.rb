# frozen_string_literal: true

# Covers `series#show`/`papers#show` responding to `format.rdf { render rdf:
# ... }` in the Rails app (GET /series/:id.rdf, GET /papers/:id.rdf) - see
# config/routes.rb's comment on why these are explicit routes here, and why
# they replace Rails' own legacy `pri_handle`-based alias for the series
# index's per-row "View RDF" link (app/templates/series/index.html.erb).
# Neither of these had any test coverage in the Rails app either.
RSpec.describe "record RDF formats", type: :request, db: true do
  describe "GET /series/:id.rdf" do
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

    it "is reachable by a guest, with no sign in required" do
      get "/series/#{series.id}.rdf"
      expect(last_response.status).to eq(200)
    end

    it "lists every paper attached to the series in ReDIF-Paper format" do
      RepecwpHanami::Repos::PaperRepo.new.create(
        series_id: series.id,
        title: "A Working Paper",
        author1first: "Jane",
        author1last: "Doe",
        creationdate: "2020-01-01",
        url: "https://www.princeton.edu/repec/wp/001.pdf",
        wpid: "1",
        papernumber: "001"
      )

      get "/series/#{series.id}.rdf"

      expect(last_response.content_type).to eq("text/plain; charset=utf-8")
      expect(last_response.body).to include("Template-Type: ReDIF-Paper 1.0")
      expect(last_response.body).to include("Author-Name: Jane  Doe")
      expect(last_response.body).to include("Title: A Working Paper")
      expect(last_response.body).to include("Handle: wp:001")
    end

    it "does not affect the plain HTML show route" do
      get "/series/#{series.id}"
      expect(last_response.status).to eq(200)
      expect(last_response.body).to include("<dt>Title</dt>")
    end
  end

  describe "GET /papers/:id.rdf" do
    let!(:paper) do
      series = RepecwpHanami::Repos::SeriesRepo.new.create(name: "Working Papers", sectionurlid: "wp")
      RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "A Working Paper")
    end

    it "is reachable by a guest, with no sign in required" do
      get "/papers/#{paper.id}.rdf"
      expect(last_response.status).to eq(200)
    end

    it "returns the paper's title as text/plain" do
      get "/papers/#{paper.id}.rdf"

      expect(last_response.content_type).to eq("text/plain; charset=utf-8")
      expect(last_response.body).to include("A Working Paper")
    end

    it "does not affect the plain HTML show route" do
      get "/papers/#{paper.id}"
      expect(last_response.status).to eq(200)
      expect(last_response.body).to include("<dt>Title</dt>")
    end
  end
end
