# frozen_string_literal: true

RSpec.describe RepecwpHanami::Relations::Archives, :db do
  subject(:relation) { Hanami.app["db.rom"].relations[:archives] }

  it "exposes the archives table's columns" do
    expect(relation.schema.map(&:name)).to include(
      :id, :handle, :name, :maintainer_email, :description, :url, :created_at, :updated_at
    )
  end

  it "has no associations, mirroring the Rails Archive model" do
    expect(relation.associations.elements.keys).to be_empty
  end
end
