# frozen_string_literal: true

module RepecwpHanami
  module Repos
    # Queries and persistence for {RepecwpHanami::Relations::Archives}.
    #
    # Ported from the Rails `Archive` model, which had no custom class or
    # instance methods -- this repo is plain CRUD.
    class ArchiveRepo < RepecwpHanami::DB::Repo
      # @return [Array<RepecwpHanami::Structs::Archive>] every archive
      def all = archives.to_a

      # @param id [Integer] the archive's primary key
      # @return [RepecwpHanami::Structs::Archive]
      # @raise [ROM::TupleCountMismatchError] if no archive has that id
      def get(id) = archives.by_pk(id).one!

      # Persists a new archive, stamping `created_at`/`updated_at` by hand
      # since ROM does not manage these columns automatically.
      #
      # @param attributes [Hash] archive attributes (name, handle,
      #   maintainer_email, description, url)
      # @return [RepecwpHanami::Structs::Archive] the persisted archive
      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        archives.changeset(:create, attributes).commit
      end

      # Updates an existing archive, bumping `updated_at`.
      #
      # @param id [Integer] the archive's primary key
      # @param attributes [Hash] attributes to change
      # @return [RepecwpHanami::Structs::Archive] the updated archive
      def update(id, attributes)
        attributes[:updated_at] = Time.now
        archives.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end

      # @param id [Integer] the archive's primary key
      # @return [void]
      def delete(id) = archives.by_pk(id).delete
    end
  end
end
