# Ported from Rails migration DeviseCreateUsers (db/migrate/20160118042726_devise_create_users.rb).
# The Devise columns created here are dropped by 20260928175225_entra_id_users.rb.
ROM::SQL.migration do
  change do
    create_table :users do
      primary_key :id

      # Database authenticatable
      column :email, String, null: false, default: ""
      column :encrypted_password, String, null: false, default: ""

      # Recoverable
      column :reset_password_token, String
      column :reset_password_sent_at, :timestamp

      # Rememberable
      column :remember_created_at, :timestamp

      # Trackable
      column :sign_in_count, Integer, default: 0, null: false
      column :current_sign_in_at, :timestamp
      column :last_sign_in_at, :timestamp
      column :current_sign_in_ip, String
      column :last_sign_in_ip, String

      column :created_at, :timestamp, null: false
      column :updated_at, :timestamp, null: false
    end

    add_index :users, :email, unique: true
    add_index :users, :reset_password_token, unique: true
  end
end
