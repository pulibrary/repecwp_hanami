# frozen_string_literal: true

RSpec.describe RepecwpHanami::Repos::SeriesRepo, :db do
  subject(:repo) { described_class.new }

  describe "#create" do
    it "persists a series and sets timestamps" do
      series = repo.create(name: "Working Papers", base_url: "https://example.org/wp")

      expect(series.name).to eq("Working Papers")
      expect(series.base_url).to eq("https://example.org/wp")
      expect(series.created_at).not_to be_nil
      expect(series.updated_at).not_to be_nil
    end
  end

  describe "#update" do
    it "updates attributes and refreshes updated_at" do
      series = repo.create(name: "Old Name")

      updated = repo.update(series.id, name: "New Name")

      expect(updated.name).to eq("New Name")
      expect(updated.updated_at).not_to be_nil
    end
  end

  describe "#get" do
    it "fetches a series by id, with its papers combined" do
      series = repo.create(name: "Working Papers")

      fetched = repo.get(series.id)
      expect(fetched.id).to eq(series.id)
      expect(fetched.name).to eq("Working Papers")
      expect(fetched.papers).to eq([])
    end
  end

  describe "#all" do
    it "returns every series, with papers combined" do
      series = repo.create(name: "Working Papers")
      RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "A Paper")

      all_series = repo.all
      expect(all_series.map(&:name)).to eq(["Working Papers"])
      expect(all_series.first.papers.size).to eq(1)
    end
  end

  describe "#destroy" do
    it "removes the series" do
      series = repo.create(name: "Working Papers")

      expect { repo.destroy(series.id) }.to change { repo.all.size }.by(-1)
    end
  end
end
