# frozen_string_literal: true

module RepecwpHanami
  module Structs
    # A persisted working paper, loaded combined with its {Series} (or
    # `nil` if it has none) via {RepecwpHanami::Repos::PaperRepo}.
    class Paper < RepecwpHanami::DB::Struct
      # Ports `Paper#format_file_url` from the Rails `Paper` model
      # (app/models/paper.rb in the source Rails app), which looked up
      # `Series.find(self.series_id)` and raised if the id was set but no
      # such series existed. Here, both "no series_id" and "a series_id
      # with no matching row" are treated the same way, since `#series`
      # comes from a left-combine rather than a second query: both
      # produce a `nil` series, so this method simply returns `nil`
      # rather than raising.
      #
      # @return [String, nil] the series' `base_url` concatenated with
      #   this paper's `papernumber`, or `nil` if the paper has no series
      def format_file_url
        return if series.nil?

        "#{series.base_url}#{papernumber}"
      end
    end
  end
end
