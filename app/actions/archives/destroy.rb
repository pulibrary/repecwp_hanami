# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from `ArchivesController#destroy`. Not linked to from any
      # view (the Rails `archives/index.html.erb` never rendered a
      # Destroy link either), but the route/action exist in both apps.
      class Destroy < RepecwpHanami::Action
        include Deps["repos.archive_repo"]

        before :require_authentication

        def handle(request, response)
          archive_repo.delete(request.params[:id].to_i)
          response.flash[:notice] = "Archive was successfully destroyed."
          response.redirect_to "/archives"
        end
      end
    end
  end
end
