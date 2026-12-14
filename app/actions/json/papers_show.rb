# frozen_string_literal: true

require "json"

module RepecwpHanami
  module Actions
    module JSON
      # Ported from `papers#show` responding to `format.json {}`
      # (app/views/papers/show.json.jbuilder in Rails) - GET
      # /papers/:id.json. See JSON::PapersIndex's comment on the field list.
      class PapersShow < RepecwpHanami::Action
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

        params do
          required(:id).value(:integer)
        end

        def handle(request, response)
          paper = RepecwpHanami::Repos::PaperRepo.new.get(request.params[:id])

          body = paper.to_h.slice(*FIELDS)
          body[:created_at] = paper.created_at&.iso8601
          body[:updated_at] = paper.updated_at&.iso8601

          response.format = :json
          response.body = body.to_json
        end
      end
    end
  end
end
