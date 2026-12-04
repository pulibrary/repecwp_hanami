# frozen_string_literal: true

module RepecwpHanami
  # Immutable, read-only entities under `app/structs/`, one per
  # relation, returned by the matching repo. Pure instance logic from
  # the Rails models (no persistence, no I/O) lives here.
  module Structs
    # A user authenticated via OmniAuth (Entra ID).
    #
    # Ports the two pure instance methods from the Rails `User` model
    # (app/models/user.rb in the source Rails app); `User.from_omniauth`
    # is a query and lives on {RepecwpHanami::Repos::UserRepo} instead.
    class User < RepecwpHanami::DB::Struct
      # @return [Boolean] whether this user's role is `"admin"`
      def admin? = role == "admin"

      # @return [String] the user's uid
      def to_s = uid
    end
  end
end
