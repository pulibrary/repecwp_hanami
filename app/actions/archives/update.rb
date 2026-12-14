# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#update (`@archive.update(archive_params)`, then
      # `redirect_to @archive, notice: '...'` on success).
      class Update < RepecwpHanami::Action
        # Same whitelist as Create - see its comment.
        PERMITTED_PARAMS = %i[handle name maintainer_email description url].freeze
        private_constant :PERMITTED_PARAMS

        before :require_login!

        def handle(request, response)
          id = request.params[:id].to_i
          attributes = request.params[:archive].slice(*PERMITTED_PARAMS)
          RepecwpHanami::Repos::ArchiveRepo.new.update(id, attributes)
          response.flash[:notice] = "Archive was successfully updated."
          response.redirect_to("/archives/#{id}")
        end
      end
    end
  end
end
