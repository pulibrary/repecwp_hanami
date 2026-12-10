# frozen_string_literal: true

module RepecwpHanami
  module Repos
    # Persistence and querying for {RepecwpHanami::Structs::Series}.
    #
    # Ported from the Rails `Series` model, which only declared `has_many :papers`.
    class SeriesRepo < RepecwpHanami::DB::Repo
      # @param id [Integer] the series' id
      # @return [RepecwpHanami::Structs::Series]
      # @raise [ROM::TupleCountMismatchError] if no series has this id
      def get(id) = series.by_pk(id).one!

      # @param attributes [Hash] series attributes; `created_at`/`updated_at` are set here
      # @return [RepecwpHanami::Structs::Series] the newly created series
      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        series.changeset(:create, attributes).commit
      end

      # @param id [Integer] the series' id
      # @param attributes [Hash] attributes to update; `updated_at` is refreshed here
      # @return [RepecwpHanami::Structs::Series] the updated series
      def update(id, attributes)
        attributes[:updated_at] = Time.now
        series.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end
    end
  end
end
