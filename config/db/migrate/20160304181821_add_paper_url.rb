ROM::SQL.migration do
  change do
    add_column :papers, :url, String
  end
end
