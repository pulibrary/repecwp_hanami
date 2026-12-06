# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from `SeriesController#index`'s `format.rdf` branch
      # (`render rdf: @series`, rendering `series/index.rdf.erb`), reachable
      # at the legacy `/priseri.rdf` path (the Rails app's `get 'priseri',
      # to: 'series#index', format: true`). See
      # `Actions::Archives::Rdf` for why this is a dedicated action/route
      # rather than a second format branch on `Actions::Series::Index`.
      class Rdf < RepecwpHanami::Action
        include Deps["repos.series_repo"]

        def handle(_request, response)
          response.headers["Content-Type"] = "text/plain"
          response.body = series_repo.all.map { |series| render_series(series) }.join
        end

        private

        def render_series(series)
          <<~RDF
            Template-type: ReDIF-Series 1.0
            Name: #{series.name}
            Provider-Name: #{series.provider_name}
            Provider-Homepage: #{series.provider_homepage}
            Provider-Institution: #{series.provider_institution}
            Maintainer-Name: #{series.maintainer_name}
            Maintainer-Email: #{series.maintainer_email}
            Type: #{series.series_type}
            Handle: #{series.handle}

          RDF
        end
      end
    end
  end
end
