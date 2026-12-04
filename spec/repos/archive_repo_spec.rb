# frozen_string_literal: true

RSpec.describe RepecwpHanami::Repos::ArchiveRepo, :db do
  subject(:repo) { described_class.new }

  describe "#create" do
    it "persists an archive with timestamps" do
      archive = repo.create(name: "RePEc Archive", handle: "repec")

      expect(archive.id).not_to be_nil
      expect(archive.created_at).not_to be_nil
      expect(archive.updated_at).not_to be_nil
    end
  end

  describe "#get" do
    it "returns the archive by id" do
      created = Factory[:archive]

      expect(repo.get(created.id).id).to eq(created.id)
    end
  end

  describe "#update" do
    it "updates attributes and bumps updated_at" do
      created = Factory[:archive, name: "Old Name"]

      updated = repo.update(created.id, name: "New Name")

      expect(updated.name).to eq("New Name")
      expect(updated.updated_at).to be > created.updated_at
    end
  end

  describe "#delete" do
    it "removes the archive" do
      created = Factory[:archive]

      repo.delete(created.id)

      expect(repo.all.map(&:id)).not_to include(created.id)
    end
  end
end
