# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#destroy (`@paper.destroy`, then
      # `redirect_to papers_url, notice: '...'`). Linked from both
      # papers/index.html.erb and papers/edit.html.erb.
      class Destroy < RepecwpHanami::Action
        params do
          required(:id).value(:integer)
        end

        before :require_login!

        def handle(request, response)
          RepecwpHanami::Repos::PaperRepo.new.destroy(request.params[:id])
          response.flash[:notice] = "Paper was successfully destroyed."
          response.redirect_to("/papers")
        end
      end
    end
  end
end
