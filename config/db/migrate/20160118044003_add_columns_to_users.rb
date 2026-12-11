# Ported from Rails migration AddColumnsToUsers (db/migrate/20160118044003_add_columns_to_users.rb).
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
