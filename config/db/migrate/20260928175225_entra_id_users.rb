ROM::SQL.migration do
  DEVISE_COLUMNS = %i[
    email encrypted_password reset_password_token reset_password_sent_at remember_created_at
    sign_in_count current_sign_in_ip last_sign_in_ip username
  ].freeze

  up do
    alter_table :users do
      DEVISE_COLUMNS.each { |column| drop_column column }
    end
    run "UPDATE users SET provider='entra_id'"
  end

  down do
    run "UPDATE users SET provider='cas'"
  end
end
