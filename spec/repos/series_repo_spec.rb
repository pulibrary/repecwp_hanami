# frozen_string_literal: true

RSpec.describe RepecwpHanami::Repos::SeriesRepo, :db do
  subject(:repo) { described_class.new }

  describe "#create" do
    it "persists a series with timestamps" do
      series = repo.create(name: "Discussion Papers", base_url: "https://example.org/wp/")

      expect(series.id).not_to be_nil
      expect(series.created_at).not_to be_nil
      expect(series.updated_at).not_to be_nil
    end
  end

  describe "#get" do
    it "returns the series by id" do
      created = Factory[:series]

      expect(repo.get(created.id).id).to eq(created.id)
    end
  end

  describe "#get_with_papers" do
    it "combines the series' papers, mirroring Series has_many :papers" do
      series = Factory[:series]
      paper = Factory[:paper, series_id: series.id]

      loaded = repo.get_with_papers(series.id)

      expect(loaded.papers.map(&:id)).to eq([paper.id])
    end

    it "returns an empty list when the series has no papers" do
      series = Factory[:series]

      expect(repo.get_with_papers(series.id).papers).to eq([])
    end
  end

  describe "#update" do
    it "updates attributes and bumps updated_at" do
      created = Factory[:series, name: "Old Name"]

      updated = repo.update(created.id, name: "New Name")

      expect(updated.name).to eq("New Name")
      expect(updated.updated_at).to be > created.updated_at
    end
  end

  describe "#delete" do
    it "removes the series" do
      created = Factory[:series]

      repo.delete(created.id)

      expect(repo.all.map(&:id)).not_to include(created.id)
    end
  end
end
