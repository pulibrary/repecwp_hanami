ROM::SQL.migration do
  change do
    add_column :users, :provider, String
    add_index :users, :provider

    add_column :users, :uid, String
    add_index :users, :uid

    add_column :users, :username, String
    add_index :users, :username
  end
end
