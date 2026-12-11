# frozen_string_literal: true

RSpec.describe RepecwpHanami::Relations::Users do
  subject(:relation) { Hanami.app["relations.users"] }

  it "maps to the users dataset" do
    expect(relation.schema.name.dataset).to eq(:users)
  end

  it "infers the columns left by the Devise-to-Entra ID migration" do
    expect(relation.schema.map(&:name)).to contain_exactly(
      :id, :created_at, :current_sign_in_at, :last_sign_in_at, :updated_at, :provider, :uid, :role
    )
  end
end
