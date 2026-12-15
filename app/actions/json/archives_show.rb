# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `archives#show` responding to `format.json {}` - GET
      # /archives/:id.json. Renders the real jbuilder template - see
      # app/templates/json/archives_show.json.jbuilder. Unlike
      # JSON::ArchivesIndex, the show template has no self-link override,
      # so `url` here is the archive's real column.
      class ArchivesShow < RepecwpHanami::Action
        include RendersJbuilder

        params do
          required(:id).value(:integer)
        end

        def handle(request, response)
          archive = RepecwpHanami::Repos::ArchiveRepo.new.get(request.params[:id])

          response.format = :json
          response.body = render_jbuilder("archives_show.json.jbuilder", archive: archive)
        end
      end
    end
  end
end
