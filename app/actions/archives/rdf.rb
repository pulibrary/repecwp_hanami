# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from `ArchivesController#index`'s `format.rdf` branch
      # (`render rdf: @archives`, rendering `archives/index.rdf.erb`),
      # reachable at the legacy `/priarch.rdf` path (the Rails app's
      # `get 'priarch', to: 'archives#index', format: true`). A dedicated
      # action/route rather than teaching `Actions::Archives::Index` a
      # second format (layer-mapping.md §6), since nothing else about
      # Index needs to branch on format -- this bypasses the view/template
      # layer entirely and builds the plain-text ReDIF body directly, the
      # same way §6 recommends for a format with no view to pair it with.
      class Rdf < RepecwpHanami::Action
        include Deps["repos.archive_repo"]

        def handle(_request, response)
          response.headers["Content-Type"] = "text/plain"
          response.body = archive_repo.all.map { |archive| render_archive(archive) }.join
        end

        private

        def render_archive(archive)
          <<~RDF
            Template-type: ReDIF-Archive 1.0
            Handle: #{archive.handle}
            Name: #{archive.name}
            Maintainer-Email: #{archive.maintainer_email}
            Description: #{archive.description&.strip}
            URL: #{archive.url}
          RDF
        end
      end
    end
  end
end
