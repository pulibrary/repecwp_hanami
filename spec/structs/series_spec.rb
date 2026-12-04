# frozen_string_literal: true

RSpec.describe RepecwpHanami::Structs::Series, :db do
  it "exposes its persisted attributes, mirroring the Rails Series model's plain AR attributes" do
    series = Factory[:series, name: "Discussion Papers", base_url: "https://example.org/wp/"]

    loaded = RepecwpHanami::Repos::SeriesRepo.new.get(series.id)

    expect(loaded).to be_a(described_class)
    expect(loaded.name).to eq("Discussion Papers")
    expect(loaded.base_url).to eq("https://example.org/wp/")
  end

  it "carries its papers when loaded via SeriesRepo#get_with_papers, mirroring has_many :papers" do
    series = Factory[:series]
    paper = Factory[:paper, series_id: series.id]

    loaded = RepecwpHanami::Repos::SeriesRepo.new.get_with_papers(series.id)

    expect(loaded.papers.map(&:id)).to eq([paper.id])
  end
end
