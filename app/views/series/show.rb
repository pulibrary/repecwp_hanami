# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from series#show, via the `set_series` before_action. `id:`
      # is pulled straight from the route param - see
      # RepecwpHanami::Views::Archives::Show's comment on why the view can
      # depend on it directly. `SeriesRepo#get` combines the series'
      # `papers` association, since app/templates/series/show.html.erb
      # calls `series.papers`.
      class Show < RepecwpHanami::View
        expose :series do |id:|
          RepecwpHanami::Repos::SeriesRepo.new.get(id.to_i)
        end
      end
    end
  end
end
