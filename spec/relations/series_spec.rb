# frozen_string_literal: true

RSpec.describe RepecwpHanami::Relations::Series, :db do
  subject(:relation) { Hanami.app["db.rom"].relations[:series] }

  it "exposes the series table's columns" do
    expect(relation.schema.map(&:name)).to include(
      :id, :name, :base_url, :handle, :created_at, :updated_at
    )
  end

  it "has a has_many :papers association, mirroring the Rails Series model" do
    expect(relation.associations.elements.keys).to contain_exactly(:papers)
  end
end
