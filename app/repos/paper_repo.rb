# frozen_string_literal: true

module RepecwpHanami
  module Repos
    # Queries and persistence for {RepecwpHanami::Relations::Papers}.
    #
    # Replaces the Rails `Paper` model's `belongs_to :series` with an
    # explicit {#paper_with_series} combine, used by both {#all} and
    # {#get} so that every loaded {RepecwpHanami::Structs::Paper} carries
    # its `series` struct (or `nil`) for {RepecwpHanami::Structs::Paper#format_file_url}.
    class PaperRepo < RepecwpHanami::DB::Repo
      # @return [Array<RepecwpHanami::Structs::Paper>] every paper, each
      #   combined with its {RepecwpHanami::Structs::Series series}
      def all = paper_with_series.to_a

      # @param id [Integer] the paper's primary key
      # @return [RepecwpHanami::Structs::Paper] combined with its series
      # @raise [ROM::TupleCountMismatchError] if no paper has that id
      def get(id) = paper_with_series.by_pk(id).one!

      # Persists a new paper, stamping `created_at`/`updated_at` by hand
      # since ROM does not manage these columns automatically.
      #
      # @param attributes [Hash] paper attributes (title, author*, series_id, ...)
      # @return [RepecwpHanami::Structs::Paper] the persisted paper
      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        papers.changeset(:create, attributes).commit
      end

      # Updates an existing paper, bumping `updated_at`.
      #
      # @param id [Integer] the paper's primary key
      # @param attributes [Hash] attributes to change
      # @return [RepecwpHanami::Structs::Paper] the updated paper, combined with its series
      def update(id, attributes)
        attributes[:updated_at] = Time.now
        papers.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end

      # @param id [Integer] the paper's primary key
      # @return [void]
      def delete(id) = papers.by_pk(id).delete

      # @return [ROM::Relation] the `papers` relation left-combined with
      #   its associated `series`, mirroring the Rails `belongs_to :series`
      private def paper_with_series = papers.combine(:series)
    end
  end
end
