# frozen_string_literal: true

module RepecwpHanami
  module Repos
    # Persistence and querying for {RepecwpHanami::Structs::User}.
    #
    # Ported from the Rails `User` model (`admin?`, `to_s`, `self.from_omniauth`).
    class UserRepo < RepecwpHanami::DB::Repo
      # @param id [Integer] the user's id
      # @return [RepecwpHanami::Structs::User]
      # @raise [ROM::TupleCountMismatchError] if no user has this id
      def get(id) = users.by_pk(id).one!

      # @param attributes [Hash] user attributes; `created_at`/`updated_at` are set here
      # @return [RepecwpHanami::Structs::User] the newly created user
      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        users.changeset(:create, attributes).commit
      end

      # @param id [Integer] the user's id
      # @param attributes [Hash] attributes to update; `updated_at` is refreshed here
      # @return [RepecwpHanami::Structs::User] the updated user
      def update(id, attributes)
        attributes[:updated_at] = Time.now
        users.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end

      # Looks up the user matching an OmniAuth provider/uid pair.
      #
      # Ported from `User.from_omniauth`; non-raising like the original's
      # `.first`, returning `nil` rather than erroring when nothing matches.
      #
      # @param omniauth_hash [Hash] an OmniAuth auth hash (or any hash with
      #   string `"provider"`/`"uid"` keys)
      # @return [RepecwpHanami::Structs::User, nil]
      def from_omniauth(omniauth_hash)
        users.where(provider: omniauth_hash["provider"], uid: omniauth_hash["uid"]).to_a.first
      end
    end
  end
end
