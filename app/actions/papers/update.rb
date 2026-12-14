# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#update (`@paper.update(paper_params)`, then
      # `redirect_to @paper, notice: '...'` on success). See Create's
      # comment re: the `suppress`/`series_id` coercions and the param
      # whitelist.
      class Update < RepecwpHanami::Action
        # Same whitelist/validation as Create - see its comment.
        params do
          required(:id).value(:integer)
          required(:paper).hash do
            optional(:title).value(:string)
            optional(:author1first).value(:string)
            optional(:author1mid).value(:string)
            optional(:author1last).value(:string)
            optional(:author1workplace).value(:string)
            optional(:author2first).value(:string)
            optional(:author2mid).value(:string)
            optional(:author2last).value(:string)
            optional(:author2workplace).value(:string)
            optional(:author3first).value(:string)
            optional(:author3mid).value(:string)
            optional(:author3last).value(:string)
            optional(:author3workplace).value(:string)
            optional(:author4first).value(:string)
            optional(:author4mid).value(:string)
            optional(:author4last).value(:string)
            optional(:author4workplace).value(:string)
            optional(:author5first).value(:string)
            optional(:author5mid).value(:string)
            optional(:author5last).value(:string)
            optional(:author5workplace).value(:string)
            optional(:abstract).value(:string)
            optional(:creationdate).value(:string)
            optional(:sectionurlid).value(:string)
            optional(:papernumber).value(:string)
            optional(:filefunction).value(:string)
            optional(:jel).value(:string)
            optional(:keywords).value(:string)
            optional(:suppress).value(:bool)
            optional(:wpid).value(:integer)
            optional(:series_id).value(:integer)
            optional(:url).value(:string)
          end
        end

        before :require_login!

        def handle(request, response)
          id = request.params[:id]
          attributes = request.params[:paper]
          # See Create's comment on this coercion.
          attributes[:suppress] = attributes[:suppress] == true

          RepecwpHanami::Repos::PaperRepo.new.update(id, attributes)
          response.flash[:notice] = "Paper was successfully updated."
          response.redirect_to("/papers/#{id}")
        end
      end
    end
  end
end
