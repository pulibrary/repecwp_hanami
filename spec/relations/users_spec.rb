# frozen_string_literal: true

RSpec.describe RepecwpHanami::Relations::Users, :db do
  subject(:relation) { Hanami.app["db.rom"].relations[:users] }

  it "exposes the users table's columns" do
    expect(relation.schema.map(&:name)).to include(
      :id, :provider, :uid, :role, :current_sign_in_at, :last_sign_in_at,
      :created_at, :updated_at
    )
  end

  it "no longer exposes the Devise columns the entra_id_users migration dropped" do
    expect(relation.schema.map(&:name)).not_to include(
      :email, :encrypted_password, :reset_password_token, :sign_in_count
    )
  end

  it "has no associations, mirroring the Rails User model" do
    expect(relation.associations.elements.keys).to be_empty
  end
end
