# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `series#index` responding to `format.json {}`, GET
      # /series.json, reached at both that URL and the legacy
      # `GET /priseri.json` alias (see Rdf::Series's comment on the
      # matching `.rdf` alias). Renders the real jbuilder template - see
      # app/templates/json/series_index.json.jbuilder, and its own comment
      # on why it uses `name`/`handle`/`sectionurlid` rather than the Rails
      # template's broken `title`/`sectionid`/`sectionpath`.
      class SeriesIndex < RepecwpHanami::Action
        include RendersJbuilder

        def handle(_request, response)
          series_list = RepecwpHanami::Repos::SeriesRepo.new.all

          response.format = :json
          response.body = render_jbuilder("series_index.json.jbuilder", series_list: series_list)
        end
      end
    end
  end
end
