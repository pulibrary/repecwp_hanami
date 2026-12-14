# frozen_string_literal: true

require "erb"

module RepecwpHanami
  module Actions
    module Rdf
      # Ported from `series#show` responding to `format.rdf { render rdf: @series }`
      # (GET /series/:id.rdf) - lists every paper in the series in ReDIF
      # format (see app/templates/series/show.rdf.erb). This is also what
      # the series index's per-row "View RDF" link
      # (app/templates/series/index.html.erb) points at.
      #
      # See Rdf::Archives's comment for why this renders plain ERB rather
      # than through Hanami::View. Unlike Rdf::Archives/Rdf::Series,
      # show.rdf.erb calls `format_authors` - a plain ERB binding has no
      # access to RepecwpHanami::Views::Helpers the way a real Hanami::View
      # Context does, so this renders it through a tiny object that mixes
      # Helpers in instead.
      class SeriesShow < RepecwpHanami::Action
        TEMPLATE_PATH = Hanami.app.root.join("app", "templates", "series", "show.rdf.erb").freeze
        private_constant :TEMPLATE_PATH

        Renderer = Struct.new(:series) do
          include RepecwpHanami::Views::Helpers

          def render = ERB.new(TEMPLATE_PATH.read, trim_mode: "-").result(binding)
        end
        private_constant :Renderer

        params do
          required(:id).value(:integer)
        end

        def handle(request, response)
          series = RepecwpHanami::Repos::SeriesRepo.new.get(request.params[:id])
          response.content_type = "text/plain; charset=utf-8"
          response.body = Renderer.new(series).render
        end
      end
    end
  end
end
