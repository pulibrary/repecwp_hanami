# frozen_string_literal: true

# Paper structs are always produced through PaperRepo (ROM dynamically extends
# the struct class with its schema's attributes per-query), so these specs
# build real instances via the repo rather than `described_class.new`.
RSpec.describe RepecwpHanami::Structs::Paper, :db do
  let(:paper_repo) { RepecwpHanami::Repos::PaperRepo.new }
  let(:series_repo) { RepecwpHanami::Repos::SeriesRepo.new }

  describe "#format_file_url" do
    it "builds the url from the combined series' base_url and the paper number" do
      series = series_repo.create(name: "Working Papers", base_url: "https://example.org/wp/")
      paper = paper_repo.create(papernumber: "42", series_id: series.id)

      expect(paper.format_file_url).to eq("https://example.org/wp/42")
    end

    it "returns nil when the paper has no series" do
      paper = paper_repo.create(papernumber: "42")

      expect(paper.format_file_url).to be_nil
    end
  end

  describe "#check_url" do
    it "does not request anything when url is nil" do
      paper = paper_repo.create(title: "No URL")

      expect(Faraday).not_to receive(:get)
      expect(paper.check_url).to be_nil
    end

    it "requests the paper's url when present" do
      paper = paper_repo.create(title: "Has URL", url: "https://example.org/paper.pdf")

      expect(Faraday).to receive(:get).with("https://example.org/paper.pdf")
      paper.check_url
    end
  end
end
