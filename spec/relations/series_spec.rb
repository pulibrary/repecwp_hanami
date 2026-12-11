# frozen_string_literal: true

RSpec.describe RepecwpHanami::Relations::Series do
  subject(:relation) { Hanami.app["relations.series"] }

  it "maps to the series dataset" do
    expect(relation.schema.name.dataset).to eq(:series)
  end

  it "declares a has_many association with papers" do
    expect(relation.associations.key?(:papers)).to be(true)
  end
end
