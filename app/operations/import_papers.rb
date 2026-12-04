# frozen_string_literal: true

require "csv"

module RepecwpHanami
  module Operations
    # Ported from Paper.import (app/models/paper.rb in the Rails app): reads a
    # CSV file and creates one paper per row.
    class ImportPapers < RepecwpHanami::Operation
      include Deps["repos.paper_repo"]

      def call(path)
        rows = step read_csv(path)
        rows.map { |row| step create_paper(row) }
      end

      private

      def read_csv(path)
        rows = CSV.read(path, headers: true).map { |row|
          row.to_h.transform_keys { |key| key.to_s.downcase.to_sym }
        }
        Success(rows)
      rescue StandardError => e
        Failure(e.message)
      end

      def create_paper(attributes)
        Success(paper_repo.create(attributes))
      rescue StandardError => e
        Failure(e.message)
      end
    end
  end
end
