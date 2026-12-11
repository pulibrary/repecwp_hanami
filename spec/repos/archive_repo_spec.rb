# frozen_string_literal: true

RSpec.describe RepecwpHanami::Repos::ArchiveRepo, :db do
  subject(:repo) { described_class.new }

  describe "#create" do
    it "persists an archive and sets timestamps" do
      archive = repo.create(name: "RePEc Archive", handle: "RePEc:abc")

      expect(archive.name).to eq("RePEc Archive")
      expect(archive.handle).to eq("RePEc:abc")
      expect(archive.created_at).not_to be_nil
      expect(archive.updated_at).not_to be_nil
    end
  end

  describe "#update" do
    it "updates attributes and refreshes updated_at" do
      archive = repo.create(name: "Old Name")

      updated = repo.update(archive.id, name: "New Name")

      expect(updated.name).to eq("New Name")
      expect(updated.updated_at).not_to be_nil
    end
  end

  describe "#get" do
    it "fetches an archive by id" do
      archive = repo.create(name: "RePEc Archive")

      expect(repo.get(archive.id)).to eq(archive)
    end
  end

  describe "#all" do
    it "returns every archive" do
      repo.create(name: "First")
      repo.create(name: "Second")

      expect(repo.all.map(&:name)).to contain_exactly("First", "Second")
    end
  end

  describe "#destroy" do
    it "removes the archive" do
      archive = repo.create(name: "RePEc Archive")

      expect { repo.destroy(archive.id) }.to change { repo.all.size }.by(-1)
    end
  end
end
