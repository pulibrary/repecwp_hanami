# frozen_string_literal: true

RSpec.describe RepecwpHanami::Operations::CheckPaperUrl, :db do
  subject(:operation) { described_class.new }

  # Ported from Paper#check_url (app/models/paper.rb in the Rails app), which
  # called `Faraday.get(self.url)` when the paper had a url.
  describe "#call" do
    it "returns a success wrapping nil when the paper has no url" do
      paper = Factory[:paper, url: nil]

      result = operation.call(paper)

      expect(result).to be_success(nil)
    end

    it "GETs the paper's url and returns the response on success" do
      paper = Factory[:paper, url: "https://example.org/paper.pdf"]
      response = instance_double(Faraday::Response, status: 200)
      allow(Faraday).to receive(:get).with(paper.url).and_return(response)

      result = operation.call(paper)

      expect(result).to be_success(response)
    end

    it "fails when the request errors" do
      paper = Factory[:paper, url: "https://example.org/paper.pdf"]
      allow(Faraday).to receive(:get).with(paper.url).and_raise(Faraday::ConnectionFailed, "boom")

      result = operation.call(paper)

      expect(result).to be_failure
    end
  end
end
