# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#create (`Archive.new(archive_params)`, then
      # `redirect_to @archive, notice: '...'` on success). There's no
      # validation layer yet (the Rails `Archive` model had none either), so
      # this always succeeds, same as the original.
      class Create < RepecwpHanami::Action
        before :require_login!

        def handle(request, response)
          archive = RepecwpHanami::Repos::ArchiveRepo.new.create(request.params[:archive])
          response.flash[:notice] = "Archive was successfully created."
          response.redirect_to("/archives/#{archive.id}")
        end
      end
    end
  end
end
