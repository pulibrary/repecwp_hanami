# frozen_string_literal: true

module RepecwpHanami
  module Relations
    # The `users` table: accounts authenticated via Entra ID (formerly Devise +
    # CAS). The `email`/`encrypted_password`/etc. Devise columns were dropped by
    # the `20260928175225_entra_id_users` migration.
    #
    # Ported from the Rails `User < ActiveRecord::Base` model.
    class Users < RepecwpHanami::DB::Relation
      schema :users, infer: true
    end
  end
end
