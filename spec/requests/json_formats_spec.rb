# frozen_string_literal: true

# Covers archives/series/papers' index/show responding to `format.json {}`
# in the Rails app (`app/views/{archives,series,papers}/{index,show}.json.jbuilder`),
# plus the legacy `priarch.json`/`priseri.json` aliases
# (spec/routing/rdf_files_menu_routing_spec.rb in the Rails app covers only
# that these two routes resolve, never that rendering them actually works -
# series' own jbuilder template never could: see
# app/actions/json/series_index.rb's comment). None of these six endpoints
# had any rendering coverage on either side before this file.
RSpec.describe "JSON formats", type: :request, db: true do
  describe "GET /archives.json" do
    it "lists every archive, with a self-link instead of the archive's own url" do
      RepecwpHanami::Repos::ArchiveRepo.new.create(handle: "pri", name: "Pliny Fisk Collection", url: "https://example.org/pri/")

      get "/archives.json"

      expect(last_response.status).to eq(200)
      body = JSON.parse(last_response.body)
      expect(body).to contain_exactly(
        hash_including("handle" => "pri", "name" => "Pliny Fisk Collection", "url" => a_string_matching(%r{\A/archives/\d+\.json\z}))
      )
    end

    it "is also reachable at the legacy /priarch.json alias" do
      get "/priarch.json"
      expect(last_response.status).to eq(200)
    end
  end

  describe "GET /archives/:id.json" do
    it "shows the archive's own url, not a self-link" do
      archive = RepecwpHanami::Repos::ArchiveRepo.new.create(handle: "pri", name: "Pliny Fisk Collection", url: "https://example.org/pri/")

      get "/archives/#{archive.id}.json"

      expect(last_response.status).to eq(200)
      body = JSON.parse(last_response.body)
      expect(body).to include("handle" => "pri", "url" => "https://example.org/pri/")
    end
  end

  describe "GET /series.json" do
    it "lists every series using the real column names" do
      RepecwpHanami::Repos::SeriesRepo.new.create(name: "Working Papers", handle: "wp", sectionurlid: "wps")

      get "/series.json"

      expect(last_response.status).to eq(200)
      body = JSON.parse(last_response.body)
      expect(body).to contain_exactly(
        hash_including("name" => "Working Papers", "handle" => "wp", "sectionurlid" => "wps")
      )
    end

    it "is also reachable at the legacy /priseri.json alias" do
      get "/priseri.json"
      expect(last_response.status).to eq(200)
    end
  end

  describe "GET /series/:id.json" do
    it "shows the series using the real column names" do
      series = RepecwpHanami::Repos::SeriesRepo.new.create(name: "Working Papers", handle: "wp", sectionurlid: "wps")

      get "/series/#{series.id}.json"

      expect(last_response.status).to eq(200)
      body = JSON.parse(last_response.body)
      expect(body).to include("id" => series.id, "name" => "Working Papers", "handle" => "wp", "sectionurlid" => "wps")
    end
  end

  describe "GET /papers.json" do
    it "lists every paper, with a self-link" do
      paper = RepecwpHanami::Repos::PaperRepo.new.create(title: "A Working Paper", papernumber: "1")

      get "/papers.json"

      expect(last_response.status).to eq(200)
      body = JSON.parse(last_response.body)
      expect(body).to contain_exactly(
        hash_including("title" => "A Working Paper", "papernumber" => "1", "url" => "/papers/#{paper.id}.json")
      )
    end
  end

  describe "GET /papers/:id.json" do
    it "shows the paper" do
      paper = RepecwpHanami::Repos::PaperRepo.new.create(title: "A Working Paper", papernumber: "1")

      get "/papers/#{paper.id}.json"

      expect(last_response.status).to eq(200)
      body = JSON.parse(last_response.body)
      expect(body).to include("id" => paper.id, "title" => "A Working Paper")
    end
  end

  describe "existing HTML/RDF formats are unaffected" do
    it "still serves the HTML show page and the .rdf format on the same resources" do
      series = RepecwpHanami::Repos::SeriesRepo.new.create(name: "Working Papers", handle: "wp", sectionurlid: "wps")
      paper = RepecwpHanami::Repos::PaperRepo.new.create(title: "A Working Paper", series_id: series.id)

      get "/series/#{series.id}"
      expect(last_response.status).to eq(200)

      get "/series/#{series.id}.rdf"
      expect(last_response.status).to eq(200)

      get "/papers/#{paper.id}.rdf"
      expect(last_response.status).to eq(200)
    end
  end
end
