# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#update (`@archive.update(archive_params)`, then
      # `redirect_to @archive, notice: '...'` on success).
      class Update < RepecwpHanami::Action
        # Same allowlist/validation as Create - see its comment.
        params do
          required(:id).value(:integer)
          required(:archive).hash do
            optional(:handle).value(:string)
            optional(:name).value(:string)
            optional(:maintainer_email).value(:string)
            optional(:description).value(:string)
            optional(:url).value(:string)
          end
        end

        before :require_login!

        def handle(request, response)
          id = request.params[:id]
          attributes = request.params[:archive]
          RepecwpHanami::Repos::ArchiveRepo.new.update(id, attributes)
          response.flash[:notice] = "Archive was successfully updated."
          response.redirect_to("/archives/#{id}")
        end
      end
    end
  end
end
