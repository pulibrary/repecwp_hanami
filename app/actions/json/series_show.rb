# frozen_string_literal: true

require "json"

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `series#show` responding to `format.json {}`
      # (app/views/series/show.json.jbuilder in Rails) - GET
      # /series/:id.json. See JSON::SeriesIndex's comment on why this uses
      # `name`/`handle`/`sectionurlid` rather than the Rails template's
      # broken `title`/`sectionid`/`sectionpath`.
      class SeriesShow < RepecwpHanami::Action
        params do
          required(:id).value(:integer)
        end

        def handle(request, response)
          series = RepecwpHanami::Repos::SeriesRepo.new.get(request.params[:id])

          body = series.to_h.slice(:id, :name, :handle, :sectionurlid)
          body[:created_at] = series.created_at&.iso8601
          body[:updated_at] = series.updated_at&.iso8601

          response.format = :json
          response.body = body.to_json
        end
      end
    end
  end
end
