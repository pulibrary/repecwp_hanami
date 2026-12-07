# frozen_string_literal: true

module RepecwpHanami
  module Repos
    # Queries and persistence for {RepecwpHanami::Relations::Series}.
    #
    # Replaces the Rails `Series` model's `has_many :papers` association
    # with an explicit {#series_with_papers} combine, exposed via
    # {#get_with_papers}.
    class SeriesRepo < RepecwpHanami::DB::Repo
      # @return [Array<RepecwpHanami::Structs::Series>] every series (without papers loaded)
      def all = series.to_a

      # @return [Array<RepecwpHanami::Structs::Series>] every series,
      #   each combined with its `papers` array -- used by
      #   {RepecwpHanami::Views::Series::Index} to show a paper count per
      #   row, mirroring the Rails index view's `series.papers.size`
      def all_with_papers = series_with_papers.to_a

      # @param id [Integer] the series' primary key
      # @return [RepecwpHanami::Structs::Series]
      # @raise [ROM::TupleCountMismatchError] if no series has that id
      def get(id) = series.by_pk(id).one!

      # @param id [Integer] the series' primary key
      # @return [RepecwpHanami::Structs::Series] combined with its `papers`
      #   array, mirroring the Rails `has_many :papers`
      # @raise [ROM::TupleCountMismatchError] if no series has that id
      def get_with_papers(id) = series_with_papers.by_pk(id).one!

      # Used by {RepecwpHanami::Actions::Series::PapersRdf} (the legacy
      # per-series `/:pri_handle/:pri_handle.rdf` route) to look the
      # series up at request time instead of baking a static route per
      # row in at boot, the way the Rails source's `pri_handle` route
      # hack did.
      #
      # @param pri_handle [String] the series' legacy `pri_handle` column
      # @return [RepecwpHanami::Structs::Series, nil] combined with its
      #   `papers` array, or `nil` if no series has that `pri_handle`
      def find_with_papers_by_pri_handle(pri_handle) = series_with_papers.where(pri_handle:).one

      # Persists a new series, stamping `created_at`/`updated_at` by hand
      # since ROM does not manage these columns automatically.
      #
      # @param attributes [Hash] series attributes (name, base_url, handle, ...)
      # @return [RepecwpHanami::Structs::Series] the persisted series
      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        series.changeset(:create, attributes).commit
      end

      # Updates an existing series, bumping `updated_at`.
      #
      # @param id [Integer] the series' primary key
      # @param attributes [Hash] attributes to change
      # @return [RepecwpHanami::Structs::Series] the updated series
      def update(id, attributes)
        attributes[:updated_at] = Time.now
        series.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end

      # @param id [Integer] the series' primary key
      # @return [void]
      def delete(id) = series.by_pk(id).delete

      # @return [ROM::Relation] the `series` relation left-combined with
      #   its associated `papers`
      def series_with_papers = series.combine(:papers)
      private :series_with_papers
    end
  end
end
