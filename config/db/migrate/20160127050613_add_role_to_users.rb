# Ported from Rails migration AddRoleToUsers (db/migrate/20160127050613_add_role_to_users.rb).
ROM::SQL.migration do
  change do
    add_column :users, :role, String
  end
end
