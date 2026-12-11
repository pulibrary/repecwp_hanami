# Ported from Rails migration AddPaperUrl (db/migrate/20160304181821_add_paper_url.rb).
ROM::SQL.migration do
  change do
    add_column :papers, :url, String
  end
end
