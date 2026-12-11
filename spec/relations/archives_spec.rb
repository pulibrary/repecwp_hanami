# frozen_string_literal: true

RSpec.describe RepecwpHanami::Relations::Archives do
  subject(:relation) { Hanami.app["relations.archives"] }

  it "maps to the archives dataset" do
    expect(relation.schema.name.dataset).to eq(:archives)
  end
end
