# frozen_string_literal: true

# User structs are produced through UserRepo (see spec/structs/paper_spec.rb
# for why), so these specs build real instances via the repo rather than
# `described_class.new`.
RSpec.describe RepecwpHanami::Structs::User, :db do
  let(:user_repo) { RepecwpHanami::Repos::UserRepo.new }

  describe "#admin?" do
    it "is true when the role is admin" do
      admin = user_repo.create(provider: "entra_id", uid: "1", role: "admin")

      expect(admin.admin?).to be(true)
    end

    it "is false for any other role" do
      member = user_repo.create(provider: "entra_id", uid: "2", role: "member")

      expect(member.admin?).to be(false)
    end
  end

  describe "#to_s" do
    it "renders as the uid" do
      user = user_repo.create(provider: "entra_id", uid: "abc123")

      expect(user.to_s).to eq("abc123")
    end
  end
end
