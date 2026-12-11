# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from papers#new (`@paper = Paper.new`) - see
      # RepecwpHanami::Views::Archives::New's comment for why `paper`
      # defaults to nil. `series_options` replaces the Rails form's
      # `options_for_select(Series.all.collect { |s| [s.sectionurlid, s.id] }, ...)`:
      # it reformats an `all_series` exposure (expected to be every Series
      # struct, from the eventual action's own `SeriesRepo#series.to_a`) into
      # [sectionurlid, id] option pairs - the view transforms data handed to
      # it, it doesn't query a repo itself.
      class New < RepecwpHanami::View
        expose :paper do
          nil
        end

        expose :series_options do |all_series:|
          all_series.to_a.map { |s| [s.sectionurlid, s.id] }
        end
      end
    end
  end
end
