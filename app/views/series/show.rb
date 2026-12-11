# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from series#show, via the `set_series` before_action. `series`
      # is expected to come from the eventual show action's own exposure of
      # the same name - specifically a Series struct with its `papers`
      # association combined (`SeriesRepo#series.combine(:papers).by_pk(id).one!`),
      # since app/templates/series/show.html.erb calls `series.papers`. No
      # action exists yet to supply it.
      class Show < RepecwpHanami::View
        expose :series
      end
    end
  end
end
