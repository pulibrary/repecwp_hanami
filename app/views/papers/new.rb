# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from papers#new (`@paper = Paper.new`) - see
      # RepecwpHanami::Views::Archives::New's comment for why `paper`
      # defaults to nil. `series_options` replaces the Rails form's
      # `options_for_select(Series.all.collect { |s| [s.sectionurlid, s.id] }, ...)`:
      # it reformats the private `all_series` exposure below (every Series
      # struct) into [sectionurlid, id] option pairs. `all_series` is its
      # own exposure, not inlined into `series_options` directly, so
      # Papers::Edit can reuse the exact same `series_options` logic against
      # its own `all_series` - a sibling exposure is referenced as a plain
      # positional block parameter (`|all_series|`, not `|all_series:|`):
      # Hanami::View resolves those as exposure dependencies (computed first,
      # in the right order) rather than as input/param lookups.
      class New < RepecwpHanami::View
        expose :paper do
          nil
        end

        expose :all_series, private: true do
          RepecwpHanami::Repos::SeriesRepo.new.all
        end

        expose :series_options do |all_series|
          all_series.to_a.map { |s| [s.sectionurlid, s.id] }
        end
      end
    end
  end
end
