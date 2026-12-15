ROM::SQL.migration do
  change do
    add_column :users, :role, String
  end
end
