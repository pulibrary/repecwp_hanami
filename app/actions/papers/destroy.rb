# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from `PapersController#destroy`. Reachable from the
      # papers index's "Destroy" link to any signed-in user (not
      # admin-gated, unlike the Edit link on papers/show) -- but that
      # link is a `data-method="delete"` anchor with a confirm dialog,
      # which needs the JS click handler this app hasn't ported yet
      # (see spec/system/papers_spec.rb's "destroying a paper" group,
      # still pending for that reason). The action/route themselves are
      # real and reachable via a direct DELETE request today.
      class Destroy < RepecwpHanami::Action
        include Deps["repos.paper_repo"]

        before :require_authentication

        def handle(request, response)
          paper_repo.delete(request.params[:id].to_i)
          response.flash[:notice] = "Paper was successfully destroyed."
          response.redirect_to "/papers"
        end
      end
    end
  end
end
