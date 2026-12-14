# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#update (`@paper.update(paper_params)`, then
      # `redirect_to @paper, notice: '...'` on success). See Create's
      # comment re: the `suppress`/`series_id` coercions and the param
      # whitelist.
      class Update < RepecwpHanami::Action
        # Same whitelist as Create - see its comment.
        PERMITTED_PARAMS = %i[
          title
          author1first author1mid author1last author1workplace
          author2first author2mid author2last author2workplace
          author3first author3mid author3last author3workplace
          author4first author4mid author4last author4workplace
          author5first author5mid author5last author5workplace
          abstract creationdate sectionurlid papernumber filefunction jel keywords
          suppress wpid series_id url
        ].freeze
        private_constant :PERMITTED_PARAMS

        before :require_login!

        def handle(request, response)
          id = request.params[:id].to_i
          attributes = request.params[:paper].slice(*PERMITTED_PARAMS)
          attributes[:suppress] = attributes[:suppress] == "true"
          attributes[:series_id] = attributes[:series_id]&.to_i

          RepecwpHanami::Repos::PaperRepo.new.update(id, attributes)
          response.flash[:notice] = "Paper was successfully updated."
          response.redirect_to("/papers/#{id}")
        end
      end
    end
  end
end
