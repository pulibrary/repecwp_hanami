# frozen_string_literal: true

module RepecwpHanami
  module Repos
    # Persistence and querying for {RepecwpHanami::Structs::Series}.
    #
    # Ported from the Rails `Series` model, which only declared `has_many :papers`.
    class SeriesRepo < RepecwpHanami::DB::Repo
      # Ported from `Series.all` (series#index). Combines each series' `papers`
      # association, since both the index view (`series.papers.size`) and the
      # `/priseri.rdf` alias need it available without a second query.
      #
      # @return [Array<RepecwpHanami::Structs::Series>]
      def all = series.combine(:papers).to_a

      # @param id [Integer] the series' id
      # @return [RepecwpHanami::Structs::Series] the series, with its {RepecwpHanami::Structs::Paper}s combined
      # @raise [ROM::TupleCountMismatchError] if no series has this id
      def get(id) = series.combine(:papers).by_pk(id).one!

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

      # @param id [Integer] the series' id
      # @return [void]
      def destroy(id) = series.by_pk(id).delete
    end
  end
end
