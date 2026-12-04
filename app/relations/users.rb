# frozen_string_literal: true

module RepecwpHanami
  # ROM relations (schema + associations only) under `app/relations/`,
  # one per table, ported from the Rails `app/models/*.rb` classes.
  module Relations
    # The `users` table: accounts authenticated via OmniAuth (Entra ID).
    #
    # Ported from the Rails `User < ActiveRecord::Base` model
    # (app/models/user.rb in the source Rails app). The original Devise
    # columns (email, encrypted_password, etc.) were dropped by the
    # `entra_id_users` migration once the app moved to pure OmniAuth/SSO;
    # only `provider`, `uid`, `role`, and the sign-in timestamps remain.
    #
    # @see RepecwpHanami::Repos::UserRepo
    # @see RepecwpHanami::Structs::User
    class Users < RepecwpHanami::DB::Relation
      schema :users, infer: true
    end
  end
end
