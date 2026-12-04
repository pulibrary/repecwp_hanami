# frozen_string_literal: true

RSpec.describe RepecwpHanami::Repos::UserRepo, :db do
  subject(:repo) { described_class.new }

  describe "#create" do
    it "persists a user with timestamps" do
      user = repo.create(provider: "entra_id", uid: "jdoe")

      expect(user.id).not_to be_nil
      expect(user.created_at).not_to be_nil
      expect(user.updated_at).not_to be_nil
    end
  end

  describe "#get" do
    it "returns the user by id" do
      created = Factory[:user]

      expect(repo.get(created.id).id).to eq(created.id)
    end
  end

  describe "#find_by_uid" do
    it "returns the user matching the uid" do
      created = Factory[:user, uid: "jdoe"]

      expect(repo.find_by_uid("jdoe").id).to eq(created.id)
    end

    it "returns nil when no user matches" do
      expect(repo.find_by_uid("nobody")).to be_nil
    end
  end

  describe "#from_omniauth" do
    it "finds a user by provider and uid, like User.from_omniauth in the Rails app" do
      created = Factory[:user, provider: "entra_id", uid: "jdoe"]

      found = repo.from_omniauth("provider" => "entra_id", "uid" => "jdoe")

      expect(found.id).to eq(created.id)
    end

    it "returns nil when provider and uid don't match any user" do
      Factory[:user, provider: "entra_id", uid: "jdoe"]

      expect(repo.from_omniauth("provider" => "cas", "uid" => "jdoe")).to be_nil
    end
  end

  describe "#update" do
    it "updates attributes and bumps updated_at" do
      created = Factory[:user, role: nil]

      updated = repo.update(created.id, role: "admin")

      expect(updated.role).to eq("admin")
      expect(updated.updated_at).to be > created.updated_at
    end
  end

  describe "#delete" do
    it "removes the user" do
      created = Factory[:user]

      repo.delete(created.id)

      expect(repo.all.map(&:id)).not_to include(created.id)
    end
  end
end
