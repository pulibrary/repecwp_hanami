# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `papers#index` responding to `format.json {}` - GET
      # /papers.json. Renders the real jbuilder template - see
      # app/templates/json/papers_index.json.jbuilder, and its own comment
      # on the self-link this restores (missing from this app's first JSON
      # port) and the field list (omits `wpid`/`url`/`series_id` even
      # though all three are real columns, matching Rails' own template).
      class PapersIndex < RepecwpHanami::Action
        include RendersJbuilder

        def handle(_request, response)
          papers = RepecwpHanami::Repos::PaperRepo.new.all

          response.format = :json
          response.body = render_jbuilder("papers_index.json.jbuilder", papers: papers)
        end
      end
    end
  end
end
