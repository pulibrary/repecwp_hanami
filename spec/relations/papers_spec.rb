# frozen_string_literal: true

RSpec.describe RepecwpHanami::Relations::Papers, :db do
  subject(:relation) { Hanami.app["db.rom"].relations[:papers] }

  it "exposes the papers table's columns" do
    expect(relation.schema.map(&:name)).to include(
      :id, :title, :papernumber, :series_id, :url, :created_at, :updated_at
    )
  end

  it "has a belongs_to :series association, mirroring the Rails Paper model" do
    expect(relation.associations.elements.keys).to contain_exactly(:series)
  end
end
