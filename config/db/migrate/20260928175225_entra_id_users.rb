# Ported from Rails migration EntraIdUsers (db/migrate/20260928175225_entra_id_users.rb).
# Drops the remaining Devise columns and marks existing users as entra_id.
ROM::SQL.migration do
  DEVISE_COLUMNS = %i[
    email encrypted_password reset_password_token reset_password_sent_at remember_created_at
    sign_in_count current_sign_in_ip last_sign_in_ip username
  ].freeze

  up do
    DEVISE_COLUMNS.each { |column| drop_column :users, column }
    run "UPDATE users SET provider='entra_id'"
  end

  down do
    run "UPDATE users SET provider='cas'"
  end
end
