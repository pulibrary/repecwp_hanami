# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `archives#index` responding to `format.json {}`, GET
      # /archives.json, reached at both that URL and the legacy
      # `GET /priarch.json` alias (see Rdf::Archives's comment on the
      # matching `.rdf` alias). Renders the real jbuilder template - see
      # app/templates/json/archives_index.json.jbuilder, and its own
      # comment on the self-link/column-shadowing quirk it faithfully
      # reproduces from Rails.
      class ArchivesIndex < RepecwpHanami::Action
        include RendersJbuilder

        def handle(_request, response)
          archives = RepecwpHanami::Repos::ArchiveRepo.new.all

          response.format = :json
          response.body = render_jbuilder("archives_index.json.jbuilder", archives: archives)
        end
      end
    end
  end
end
