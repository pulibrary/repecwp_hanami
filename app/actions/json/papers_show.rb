# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `papers#show` responding to `format.json {}` - GET
      # /papers/:id.json. Renders the real jbuilder template - see
      # app/templates/json/papers_show.json.jbuilder, and its own comment
      # on the field list.
      class PapersShow < RepecwpHanami::Action
        include RendersJbuilder

        params do
          required(:id).value(:integer)
        end

        def handle(request, response)
          paper = RepecwpHanami::Repos::PaperRepo.new.get(request.params[:id])

          response.format = :json
          response.body = render_jbuilder("papers_show.json.jbuilder", paper: paper)
        end
      end
    end
  end
end
