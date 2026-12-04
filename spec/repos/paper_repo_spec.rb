# frozen_string_literal: true

RSpec.describe RepecwpHanami::Repos::PaperRepo, :db do
  subject(:repo) { described_class.new }

  describe "#create" do
    it "persists a paper with timestamps" do
      paper = repo.create(title: "A Paper", papernumber: "0001")

      expect(paper.id).not_to be_nil
      expect(paper.created_at).not_to be_nil
      expect(paper.updated_at).not_to be_nil
    end
  end

  describe "#get" do
    it "returns the paper combined with its series, mirroring Paper belongs_to :series" do
      series = Factory[:series]
      created = Factory[:paper, series_id: series.id]

      loaded = repo.get(created.id)

      expect(loaded.id).to eq(created.id)
      expect(loaded.series.id).to eq(series.id)
    end

    it "has a nil series when the paper has no series_id" do
      created = Factory[:paper, series_id: nil]

      expect(repo.get(created.id).series).to be_nil
    end
  end

  describe "#update" do
    it "updates attributes and bumps updated_at" do
      created = Factory[:paper, title: "Old Title"]

      updated = repo.update(created.id, title: "New Title")

      expect(updated.title).to eq("New Title")
      expect(updated.updated_at).to be > created.updated_at
    end
  end

  describe "#delete" do
    it "removes the paper" do
      created = Factory[:paper]

      repo.delete(created.id)

      expect(repo.all.map(&:id)).not_to include(created.id)
    end
  end
end
