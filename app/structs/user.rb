# frozen_string_literal: true

module RepecwpHanami
  module Structs
    # An authenticated user (Entra ID / OmniAuth).
    class User < RepecwpHanami::DB::Struct
      # @return [Boolean] whether this user has the "admin" role
      def admin? = role == "admin"

      # @return [String] the user's OmniAuth uid
      def to_s = uid
    end
  end
end
