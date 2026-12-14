# frozen_string_literal: true

require "json"

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `archives#show` responding to `format.json {}`
      # (app/views/archives/show.json.jbuilder in Rails) - GET
      # /archives/:id.json. Unlike JSON::ArchivesIndex, the show jbuilder
      # template has no self-link override, so `url` here is the archive's
      # real column.
      class ArchivesShow < RepecwpHanami::Action
        params do
          required(:id).value(:integer)
        end

        def handle(request, response)
          archive = RepecwpHanami::Repos::ArchiveRepo.new.get(request.params[:id])

          body = archive.to_h.slice(:id, :handle, :name, :maintainer_email, :description, :url)
          body[:created_at] = archive.created_at&.iso8601
          body[:updated_at] = archive.updated_at&.iso8601

          response.format = :json
          response.body = body.to_json
        end
      end
    end
  end
end
