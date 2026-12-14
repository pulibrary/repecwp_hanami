# frozen_string_literal: true

require "erb"

module RepecwpHanami
  module Actions
    module Rdf
      # Ported from `papers#show` responding to `format.rdf { render rdf: @paper }`
      # (GET /papers/:id.rdf). See Rdf::Archives's comment for why this
      # renders plain ERB rather than through Hanami::View.
      class PaperShow < RepecwpHanami::Action
        TEMPLATE_PATH = Hanami.app.root.join("app", "templates", "papers", "show.rdf.erb").freeze
        private_constant :TEMPLATE_PATH

        params do
          required(:id).value(:integer)
        end

        def handle(request, response)
          paper = RepecwpHanami::Repos::PaperRepo.new.get(request.params[:id])
          response.content_type = "text/plain; charset=utf-8"
          response.body = ERB.new(TEMPLATE_PATH.read, trim_mode: "-").result_with_hash(paper: paper)
        end
      end
    end
  end
end
