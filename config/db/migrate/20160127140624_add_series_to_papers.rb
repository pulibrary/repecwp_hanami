# Ported from Rails migration AddSeriesToPapers (db/migrate/20160127140624_add_series_to_papers.rb).
ROM::SQL.migration do
  change do
    alter_table :papers do
      add_foreign_key :series_id, :series, index: true
    end
  end
end
