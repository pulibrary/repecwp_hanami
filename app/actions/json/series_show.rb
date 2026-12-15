# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `series#show` responding to `format.json {}` - GET
      # /series/:id.json. Renders the real jbuilder template - see
      # app/templates/json/series_show.json.jbuilder, and its own comment
      # on why it uses `name`/`handle`/`sectionurlid` rather than the Rails
      # template's broken `title`/`sectionid`/`sectionpath`.
      class SeriesShow < RepecwpHanami::Action
        include RendersJbuilder

        params do
          required(:id).value(:integer)
        end

        def handle(request, response)
          series = RepecwpHanami::Repos::SeriesRepo.new.get(request.params[:id])

          response.format = :json
          response.body = render_jbuilder("series_show.json.jbuilder", series: series)
        end
      end
    end
  end
end
