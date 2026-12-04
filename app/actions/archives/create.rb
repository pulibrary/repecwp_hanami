# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from `ArchivesController#create`. The Rails `Archive`
      # model has no validations, so there's no failure mode to model
      # with a `Dry::Operation` here (layer-mapping.md §12) -- this is
      # the honest port of "nothing here can fail", a plain repo call.
      class Create < RepecwpHanami::Action
        include Deps["repos.archive_repo"]

        before :require_authentication

        PERMITTED_PARAMS = %i[handle name maintainer_email description url].freeze
        private_constant :PERMITTED_PARAMS

        def handle(request, response)
          archive = archive_repo.create(archive_params(request))
          response.flash[:notice] = "Archive was successfully created."
          response.redirect_to "/archives/#{archive.id}"
        end

        private

        # Ports `archive_params` (`params.require(:archive).permit(...)`).
        def archive_params(request)
          request.params[:archive].to_h.slice(*PERMITTED_PARAMS)
        end
      end
    end
  end
end
