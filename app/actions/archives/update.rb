# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#update (`@archive.update(archive_params)`, then
      # `redirect_to @archive, notice: '...'` on success).
      class Update < RepecwpHanami::Action
        before :require_login!

        def handle(request, response)
          id = request.params[:id].to_i
          RepecwpHanami::Repos::ArchiveRepo.new.update(id, request.params[:archive])
          response.flash[:notice] = "Archive was successfully updated."
          response.redirect_to("/archives/#{id}")
        end
      end
    end
  end
end
