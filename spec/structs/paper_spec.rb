# frozen_string_literal: true

RSpec.describe RepecwpHanami::Structs::Paper, :db do
  let(:paper_repo) { RepecwpHanami::Repos::PaperRepo.new }

  describe "#format_file_url" do
    it "combines the series base_url with the papernumber" do
      series = Factory[:series, base_url: "https://example.org/wp/"]
      paper = Factory[:paper, series_id: series.id, papernumber: "0042"]

      loaded = paper_repo.get(paper.id)

      expect(loaded.format_file_url).to eq("https://example.org/wp/0042")
    end

    it "is nil when the paper has no series" do
      paper = Factory[:paper, series_id: nil]

      loaded = paper_repo.get(paper.id)

      expect(loaded.format_file_url).to be_nil
    end
  end
end
