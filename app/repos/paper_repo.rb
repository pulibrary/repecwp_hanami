# frozen_string_literal: true

require "csv"

module RepecwpHanami
  module Repos
    # Persistence and querying for {RepecwpHanami::Structs::Paper}.
    #
    # Ported from the Rails `Paper` model (`belongs_to :series`, `self.import`).
    class PaperRepo < RepecwpHanami::DB::Repo
      # Ported from `Paper.all` (papers#index).
      #
      # @return [Array<RepecwpHanami::Structs::Paper>]
      def all = papers.to_a

      # Same as {#all}, but with each paper's {RepecwpHanami::Structs::Series}
      # combined - for callers (like `lib/tasks/repec.rake`'s `url_check`)
      # that need `#format_file_url` on every paper, which only works once
      # `#series` is loaded (see this class' `#get`).
      #
      # @return [Array<RepecwpHanami::Structs::Paper>]
      def all_with_series = papers_with_series.to_a

      # @param id [Integer] the paper's id
      # @return [RepecwpHanami::Structs::Paper] the paper, with its {RepecwpHanami::Structs::Series} combined
      # @raise [ROM::TupleCountMismatchError] if no paper has this id
      def get(id) = papers_with_series.by_pk(id).one!

      # @param attributes [Hash] paper attributes; `created_at`/`updated_at` are set here
      # @return [RepecwpHanami::Structs::Paper] the newly created paper
      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        created = papers.changeset(:create, attributes).commit
        get(created.id)
      end

      # @param id [Integer] the paper's id
      # @param attributes [Hash] attributes to update; `updated_at` is refreshed here
      # @return [RepecwpHanami::Structs::Paper] the updated paper
      def update(id, attributes)
        attributes[:updated_at] = Time.now
        papers.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end

      # @param id [Integer] the paper's id
      # @return [void]
      def destroy(id) = papers.by_pk(id).delete

      # Bulk-creates one paper per row of a CSV file.
      #
      # Ported from `Paper.import`; `csv_path` is a path to a CSV file on disk
      # (the Rails method's `csv_string` parameter name was misleading).
      #
      # @param csv_path [String] path to a CSV file, with a header row whose
      #   columns match paper attribute names
      # @return [void]
      def import(csv_path)
        CSV.foreach(csv_path, headers: true) do |row|
          create(row.to_hash.transform_keys(&:to_sym))
        end
      end

      private

      # @return [ROM::Relation] the papers relation with its series eager-loaded
      def papers_with_series = papers.combine(:series)
    end
  end
end
