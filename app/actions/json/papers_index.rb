# frozen_string_literal: true

require "json"

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `papers#index` responding to `format.json {}`
      # (app/views/papers/index.json.jbuilder in Rails) - GET /papers.json.
      # Unlike archives/series' own index.json.jbuilder, this one has no
      # self-link override, and the field list omits `wpid`/`url`/
      # `series_id` even though all three are real columns - also true of
      # JSON::PapersShow below, and both ported as-is rather than expanded,
      # since that's the actual field list Rails serves.
      class PapersIndex < RepecwpHanami::Action
        FIELDS = %i[
          id title
          author1first author1mid author1last author1workplace
          author2first author2mid author2last author2workplace
          author3first author3mid author3last author3workplace
          author4first author4mid author4last author4workplace
          author5first author5mid author5last author5workplace
          abstract creationdate sectionurlid papernumber filefunction jel keywords suppress
        ].freeze
        private_constant :FIELDS

        def handle(_request, response)
          papers = RepecwpHanami::Repos::PaperRepo.new.all.map { |paper| paper.to_h.slice(*FIELDS) }

          response.format = :json
          response.body = papers.to_json
        end
      end
    end
  end
end
