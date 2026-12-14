# frozen_string_literal: true

require "tempfile"

RSpec.describe RepecwpHanami::Repos::PaperRepo, :db do
  subject(:repo) { described_class.new }
  let(:series_repo) { RepecwpHanami::Repos::SeriesRepo.new }

  describe "#create / #get" do
    it "persists a paper and combines its series" do
      series = series_repo.create(name: "Working Papers", base_url: "https://example.org/wp/")

      paper = repo.create(title: "A Paper", papernumber: "123", series_id: series.id)

      expect(paper.title).to eq("A Paper")
      expect(paper.series.id).to eq(series.id)
      expect(repo.get(paper.id).series.id).to eq(series.id)
    end

    it "combines a nil series when none is set" do
      paper = repo.create(title: "No Series")

      expect(paper.series).to be_nil
    end
  end

  describe "#update" do
    it "updates attributes and refreshes updated_at" do
      paper = repo.create(title: "Old Title")

      updated = repo.update(paper.id, title: "New Title")

      expect(updated.title).to eq("New Title")
      expect(updated.updated_at).not_to be_nil
    end
  end

  describe "#all" do
    it "returns every paper" do
      repo.create(title: "First")
      repo.create(title: "Second")

      expect(repo.all.map(&:title)).to contain_exactly("First", "Second")
    end
  end

  describe "#all_with_series" do
    it "returns every paper with its series combined" do
      series = series_repo.create(name: "Working Papers", base_url: "https://example.org/wp/")
      repo.create(title: "First", series_id: series.id)
      repo.create(title: "Second")

      papers = repo.all_with_series.sort_by(&:title)
      expect(papers.map(&:series).map { |s| s&.id }).to eq([series.id, nil])
    end
  end

  describe "#destroy" do
    it "removes the paper" do
      paper = repo.create(title: "A Paper")

      expect { repo.destroy(paper.id) }.to change { repo.all.size }.by(-1)
    end
  end

  describe "#import" do
    it "creates a paper for each CSV row" do
      csv = Tempfile.new(["papers", ".csv"])
      csv.write("title,papernumber\nFirst Paper,1\nSecond Paper,2\n")
      csv.rewind

      expect { repo.import(csv.path) }.to change { repo.papers.to_a.size }.by(2)

      titles = repo.papers.to_a.map { |paper| paper[:title] }
      expect(titles).to contain_exactly("First Paper", "Second Paper")
    ensure
      csv.close!
    end
  end
end
