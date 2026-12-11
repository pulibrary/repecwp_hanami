# frozen_string_literal: true

RSpec.describe RepecwpHanami::Repos::UserRepo, :db do
  subject(:repo) { described_class.new }

  describe "#create" do
    it "persists a user and sets timestamps" do
      user = repo.create(provider: "entra_id", uid: "abc123", role: "admin")

      expect(user.provider).to eq("entra_id")
      expect(user.uid).to eq("abc123")
      expect(user.created_at).not_to be_nil
      expect(user.updated_at).not_to be_nil
    end
  end

  describe "#from_omniauth" do
    it "finds the user matching provider and uid" do
      user = repo.create(provider: "entra_id", uid: "abc123")
      repo.create(provider: "entra_id", uid: "other")

      found = repo.from_omniauth("provider" => "entra_id", "uid" => "abc123")

      expect(found.id).to eq(user.id)
    end

    it "returns nil when no user matches" do
      expect(repo.from_omniauth("provider" => "entra_id", "uid" => "missing")).to be_nil
    end
  end
end
