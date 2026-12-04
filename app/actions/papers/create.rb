# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from `PapersController#create`.
      class Create < RepecwpHanami::Action
        include Deps["repos.paper_repo"]

        before :require_authentication

        PERMITTED_PARAMS = %i[
          title
          author1first author1mid author1last author1workplace
          author2first author2mid author2last author2workplace
          author3first author3mid author3last author3workplace
          author4first author4mid author4last author4workplace
          author5first author5mid author5last author5workplace
          abstract creationdate sectionurlid papernumber filefunction
          jel keywords suppress wpid series_id url
        ].freeze
        private_constant :PERMITTED_PARAMS

        def handle(request, response)
          paper = paper_repo.create(paper_params(request))
          response.flash[:notice] = "Paper was successfully created."
          response.redirect_to "/papers/#{paper.id}"
        end

        private

        def paper_params(request)
          attributes = request.params[:paper].to_h.slice(*PERMITTED_PARAMS)
          # `check_box`'s default unchecked/checked values are "0"/"1"
          # (layer-mapping.md §17), not the boolean `suppress` column
          # Postgres expects -- there's no `params do` schema here to
          # coerce this for us (§16), so it's done by hand, same as the
          # Rails source would have via its own checkbox convention.
          attributes[:suppress] = attributes[:suppress] == "1" if attributes.key?(:suppress)
          attributes
        end
      end
    end
  end
end
