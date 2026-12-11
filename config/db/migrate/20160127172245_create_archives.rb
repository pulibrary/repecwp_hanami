# Ported from Rails migration CreateArchives (db/migrate/20160127172245_create_archives.rb).
ROM::SQL.migration do
  change do
    create_table :archives do
      primary_key :id
      column :handle, String
      column :name, String
      column :maintainer_email, String
      column :description, :text
      column :url, String

      column :created_at, :timestamp, null: false
      column :updated_at, :timestamp, null: false
    end
  end
end
