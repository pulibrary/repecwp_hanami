# frozen_string_literal: true

require "tempfile"

RSpec.describe RepecwpHanami::Operations::ImportPapers, :db do
  subject(:operation) { described_class.new }

  let(:paper_repo) { RepecwpHanami::Repos::PaperRepo.new }

  # Ported from Paper.import (app/models/paper.rb in the Rails app), which
  # read a CSV file and created one paper per row via `Paper.create!`.
  describe "#call" do
    it "creates one paper per CSV row" do
      Tempfile.create(["papers", ".csv"]) do |file|
        file.write("title,papernumber\nFirst Paper,0001\nSecond Paper,0002\n")
        file.flush

        result = operation.call(file.path)

        expect(result).to be_success
        papers = result.value!
        expect(papers.map(&:title)).to contain_exactly("First Paper", "Second Paper")
        expect(papers.map(&:papernumber)).to contain_exactly("0001", "0002")
      end
    end

    it "matches CSV headers to paper columns case-insensitively" do
      Tempfile.create(["papers", ".csv"]) do |file|
        file.write("WPID,Title\n7,Upper Case Headers\n")
        file.flush

        result = operation.call(file.path)

        expect(result).to be_success
        paper = result.value!.first
        expect(paper.wpid).to eq(7)
        expect(paper.title).to eq("Upper Case Headers")
      end
    end

    it "fails when the file doesn't exist" do
      result = operation.call("/no/such/file.csv")

      expect(result).to be_failure
    end
  end
end
