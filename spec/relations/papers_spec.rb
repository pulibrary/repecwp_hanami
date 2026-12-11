# frozen_string_literal: true

RSpec.describe RepecwpHanami::Relations::Papers do
  subject(:relation) { Hanami.app["relations.papers"] }

  it "maps to the papers dataset" do
    expect(relation.schema.name.dataset).to eq(:papers)
  end

  it "declares a belongs_to association with series" do
    expect(relation.associations.key?(:series)).to be(true)
  end
end
