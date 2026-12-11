# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from series#index (`@series = Series.all`), exposed as
      # `series_list` - see app/templates/series/index.html.erb's comment on
      # the naming. `SeriesRepo#all` combines each entry's `papers`
      # association, since the template calls `series.papers.size`.
      class Index < RepecwpHanami::View
        expose :series_list do
          RepecwpHanami::Repos::SeriesRepo.new.all
        end
      end
    end
  end
end
