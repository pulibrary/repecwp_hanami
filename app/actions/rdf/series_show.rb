# frozen_string_literal: true

require "erb"

module RepecwpHanami
  module Actions
    module Rdf
      # Handles GET /series/:id.rdf - lists every paper in the series in
      # ReDIF format (see app/templates/series/show.rdf.erb). This is also
      # what the series index's per-row "View RDF" link
      # (app/templates/series/index.html.erb) points at.
      #
      # See Rdf::Archives's comment for why this renders plain ERB rather
      # than through Hanami::View. Unlike Rdf::Archives/Rdf::Series,
      # show.rdf.erb needs each paper's formatted author list, so this
      # renders it through a tiny object that provides that method to the
      # template's binding.
      class SeriesShow < RepecwpHanami::Action
        TEMPLATE_PATH = Hanami.app.root.join("app", "templates", "series", "show.rdf.erb").freeze
        private_constant :TEMPLATE_PATH

        Renderer = Struct.new(:series) do
          def render = ERB.new(TEMPLATE_PATH.read, trim_mode: "-").result(binding)

          # @param paper [RepecwpHanami::Structs::Paper]
          # @return [Array<Hash>] one entry per non-blank author1..5, each
          #   with :name, :fname, :lname, :workplace
          def format_authors(paper)
            (1..5).filter_map do |n|
              first = paper.public_send(:"author#{n}first")
              next if first.nil? || first.empty?

              names = [first, paper.public_send(:"author#{n}mid"), paper.public_send(:"author#{n}last")]
              names.delete("NULL")

              {
                name: names.join(" "),
                fname: first,
                lname: paper.public_send(:"author#{n}last"),
                workplace: paper.public_send(:"author#{n}workplace")
              }
            end
          end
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
