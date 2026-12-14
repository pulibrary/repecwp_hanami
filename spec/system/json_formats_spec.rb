# frozen_string_literal: true

# Full field-level coverage already lives in spec/requests/json_formats_spec.rb;
# these confirm the six JSON endpoints (plus the two legacy aliases) are
# genuinely reachable through a real browser visit, the same way
# spec/system/papers_spec.rb's "paper.rdf" example covers papers/:id.rdf --
# none of these are linked from any view (confirmed via grep, same as the
# per-record .rdf routes), so each is hit with a direct `visit` rather than
# a click.
RSpec.describe "JSON formats", type: :feature, db: true do
  let!(:archive) do
    RepecwpHanami::Repos::ArchiveRepo.new.create(handle: "pri", name: "Pliny Fisk Collection", url: "https://example.org/pri/")
  end

  let!(:series) do
    RepecwpHanami::Repos::SeriesRepo.new.create(name: "Working Papers", handle: "wp", sectionurlid: "wp")
  end

  let!(:paper) do
    RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "A Working Paper")
  end

  it "lists archives at /archives.json, with no in-app link pointing at it" do
    visit "/archives.json"
    expect(page).to have_content('"name":"Pliny Fisk Collection"')
  end

  it "shows a single archive at /archives/:id.json" do
    visit "/archives/#{archive.id}.json"
    expect(page).to have_content('"url":"https://example.org/pri/"')
  end

  it "lists series at /series.json" do
    visit "/series.json"
    expect(page).to have_content('"name":"Working Papers"')
  end

  it "shows a single series at /series/:id.json" do
    visit "/series/#{series.id}.json"
    expect(page).to have_content('"name":"Working Papers"')
  end

  it "lists papers at /papers.json" do
    visit "/papers.json"
    expect(page).to have_content('"title":"A Working Paper"')
  end

  it "shows a single paper at /papers/:id.json" do
    visit "/papers/#{paper.id}.json"
    expect(page).to have_content('"title":"A Working Paper"')
  end

  it "is also reachable at the legacy /priarch.json alias" do
    visit "/priarch.json"
    expect(page).to have_content('"name":"Pliny Fisk Collection"')
  end

  it "is also reachable at the legacy /priseri.json alias" do
    visit "/priseri.json"
    expect(page).to have_content('"name":"Working Papers"')
  end
end
