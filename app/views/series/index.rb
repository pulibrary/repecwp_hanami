# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from series#index (`@series = Series.all`), exposed as
      # `series_list` - see app/templates/series/index.html.erb's comment on
      # the naming. Each entry is expected to come from the eventual index
      # action with its `papers` association combined
      # (`SeriesRepo#series.combine(:papers)`), since the template calls
      # `series.papers.size`. No action exists yet to supply it.
      class Index < RepecwpHanami::View
        expose :series_list
      end
    end
  end
end
