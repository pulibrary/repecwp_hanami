# frozen_string_literal: true

module RepecwpHanami
  module Repos
    # Persistence and querying for {RepecwpHanami::Structs::Archive}.
    #
    # Ported from the Rails `Archive` model, which declared no behavior of its own.
    class ArchiveRepo < RepecwpHanami::DB::Repo
      # Ported from `Archive.all` (archives#index).
      #
      # @return [Array<RepecwpHanami::Structs::Archive>]
      def all = archives.to_a

      # @param id [Integer] the archive's id
      # @return [RepecwpHanami::Structs::Archive]
      # @raise [ROM::TupleCountMismatchError] if no archive has this id
      def get(id) = archives.by_pk(id).one!

      # @param attributes [Hash] archive attributes; `created_at`/`updated_at` are set here
      # @return [RepecwpHanami::Structs::Archive] the newly created archive
      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        archives.changeset(:create, attributes).commit
      end

      # @param id [Integer] the archive's id
      # @param attributes [Hash] attributes to update; `updated_at` is refreshed here
      # @return [RepecwpHanami::Structs::Archive] the updated archive
      def update(id, attributes)
        attributes[:updated_at] = Time.now
        archives.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end

      # @param id [Integer] the archive's id
      # @return [void]
      def destroy(id) = archives.by_pk(id).delete
    end
  end
end
