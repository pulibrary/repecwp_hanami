# frozen_string_literal: true

module RepecwpHanami
  # Query/persistence objects under `app/repos/`, one per relation,
  # replacing the Rails models' `ActiveRecord` class methods and
  # associations.
  module Repos
    # Queries and persistence for {RepecwpHanami::Relations::Users}.
    #
    # {#from_omniauth} ports `User.from_omniauth` from the Rails `User`
    # model (app/models/user.rb in the source Rails app).
    class UserRepo < RepecwpHanami::DB::Repo
      # @return [Array<RepecwpHanami::Structs::User>] every user
      def all = users.to_a

      # @param id [Integer] the user's primary key
      # @return [RepecwpHanami::Structs::User]
      # @raise [ROM::TupleCountMismatchError] if no user has that id
      def get(id) = users.by_pk(id).one!

      # @param uid [String] the OmniAuth uid to look up
      # @return [RepecwpHanami::Structs::User, nil] the matching user, or
      #   `nil` if none is found
      def find_by_uid(uid) = users.where(uid: uid).one

      # Ports `User.from_omniauth(omniauth_hash)`: finds the user matching
      # an OmniAuth auth hash's provider and uid.
      #
      # @param omniauth_hash [Hash] an OmniAuth auth hash (or any hash
      #   with string `"provider"`/`"uid"` keys)
      # @return [RepecwpHanami::Structs::User, nil] the matching user, or
      #   `nil` if none is found
      def from_omniauth(omniauth_hash)
        users.where(provider: omniauth_hash["provider"], uid: omniauth_hash["uid"]).one
      end

      # Persists a new user, stamping `created_at`/`updated_at` by hand
      # since ROM does not manage these columns automatically.
      #
      # @param attributes [Hash] user attributes (provider, uid, role, ...)
      # @return [RepecwpHanami::Structs::User] the persisted user
      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        users.changeset(:create, attributes).commit
      end

      # Updates an existing user, bumping `updated_at`.
      #
      # @param id [Integer] the user's primary key
      # @param attributes [Hash] attributes to change
      # @return [RepecwpHanami::Structs::User] the updated user
      def update(id, attributes)
        attributes[:updated_at] = Time.now
        users.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end

      # @param id [Integer] the user's primary key
      # @return [void]
      def delete(id) = users.by_pk(id).delete
    end
  end
end
