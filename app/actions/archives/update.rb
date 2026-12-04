# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from `ArchivesController#update`.
      class Update < RepecwpHanami::Action
        include Deps["repos.archive_repo"]

        before :require_authentication

        PERMITTED_PARAMS = %i[handle name maintainer_email description url].freeze
        private_constant :PERMITTED_PARAMS

        def handle(request, response)
          archive = archive_repo.update(request.params[:id].to_i, archive_params(request))
          response.flash[:notice] = "Archive was successfully updated."
          response.redirect_to "/archives/#{archive.id}"
        end

        private

        def archive_params(request)
          request.params[:archive].to_h.slice(*PERMITTED_PARAMS)
        end
      end
    end
  end
end
