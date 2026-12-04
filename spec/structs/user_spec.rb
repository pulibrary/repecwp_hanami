# frozen_string_literal: true

RSpec.describe RepecwpHanami::Structs::User, :db do
  let(:user_repo) { RepecwpHanami::Repos::UserRepo.new }

  describe "#admin?" do
    it "is true when role is admin" do
      created = Factory[:user, role: "admin"]
      expect(user_repo.get(created.id).admin?).to be true
    end

    it "is false for any other role" do
      created = Factory[:user, role: "reader"]
      expect(user_repo.get(created.id).admin?).to be false
    end

    it "is false when role is nil" do
      created = Factory[:user, role: nil]
      expect(user_repo.get(created.id).admin?).to be false
    end
  end

  describe "#to_s" do
    it "returns the uid" do
      created = Factory[:user, uid: "jdoe"]
      expect(user_repo.get(created.id).to_s).to eq("jdoe")
    end
  end
end
