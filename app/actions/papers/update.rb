# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#update (`@paper.update(paper_params)`, then
      # `redirect_to @paper, notice: '...'` on success). See Create's
      # comment re: the `suppress`/`series_id` coercions.
      class Update < RepecwpHanami::Action
        before :require_login!

        def handle(request, response)
          id = request.params[:id].to_i
          attributes = request.params[:paper].dup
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
