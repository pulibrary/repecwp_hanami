# frozen_string_literal: true

RSpec.describe RepecwpHanami::Structs::Archive, :db do
  it "exposes its persisted attributes, mirroring the Rails Archive model's plain AR attributes" do
    archive = Factory[:archive, name: "RePEc Archive", handle: "repec"]

    loaded = RepecwpHanami::Repos::ArchiveRepo.new.get(archive.id)

    expect(loaded).to be_a(described_class)
    expect(loaded.name).to eq("RePEc Archive")
    expect(loaded.handle).to eq("repec")
  end
end
