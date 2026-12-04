# frozen_string_literal: true

require "csv"

module RepecwpHanami
  # Fallible business logic (`Dry::Operation` subclasses) for behavior
  # the Rails models could not express purely -- real I/O (CSV files,
  # HTTP requests) that was ported out of `app/structs` and into here.
  module Operations
    # Ports `Paper.import(csv_string)` from the Rails `Paper` model
    # (app/models/paper.rb in the source Rails app), which read a CSV
    # file and called `Paper.create!` once per row.
    #
    # CSV header names are matched to paper columns case-insensitively
    # (`"WPID"`/`"Title"` as well as `"wpid"`/`"title"`), since the
    # original fixture data (spec/fixtures/workingpapers.1-18-16.csv in
    # the Rails app) uses capitalized headers that don't literally match
    # the lowercase database column names the Rails model's mass
    # assignment would have required.
    #
    # Unlike the original, which let `CSV.foreach`/`Paper.create!` raise
    # on any problem, this is a {RepecwpHanami::Operation}: both a
    # missing/unreadable file and a failed row insert surface as a
    # `Dry::Monads::Result::Failure` instead of an exception.
    class ImportPapers < RepecwpHanami::Operation
      include Deps["repos.paper_repo"]

      # @param path [String] path to a CSV file, with a header row, whose
      #   columns match (case-insensitively) the `papers` table's columns
      # @return [Dry::Monads::Result::Success(Array<RepecwpHanami::Structs::Paper>)]
      #   one persisted paper per CSV row, in file order
      # @return [Dry::Monads::Result::Failure(String)] if the file can't
      #   be read/parsed, or any row fails to persist
      def call(path)
        rows = step read_csv(path)
        rows.map { |row| step create_paper(row) }
      end

      private

      # @param path [String] path to the CSV file
      # @return [Dry::Monads::Result::Success(Array<Hash>)] one symbol-keyed,
      #   downcased-header hash per row
      # @return [Dry::Monads::Result::Failure(String)] if the file is
      #   missing or isn't valid CSV
      def read_csv(path)
        rows = CSV.read(path, headers: true).map { |row|
          row.to_h.transform_keys { |key| key.to_s.downcase.to_sym }
        }
        Success(rows)
      rescue StandardError => e
        Failure(e.message)
      end

      # @param attributes [Hash] attributes for one paper (as produced by {#read_csv})
      # @return [Dry::Monads::Result::Success(RepecwpHanami::Structs::Paper)]
      # @return [Dry::Monads::Result::Failure(String)] if persisting the row fails
      def create_paper(attributes)
        Success(paper_repo.create(attributes))
      rescue StandardError => e
        Failure(e.message)
      end
    end
  end
end
