# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#create (`Archive.new(archive_params)`, then
      # `redirect_to @archive, notice: '...'` on success). There's no
      # validation layer yet (the Rails `Archive` model had none either), so
      # this always succeeds, same as the original.
      class Create < RepecwpHanami::Action
        # Ported from `ArchivesController#archive_params`'s
        # `params.require(:archive).permit(...)` - without this, a client
        # could set `id`/`created_at`/`updated_at` directly, or anything
        # else that happens to be a real column, since a plain repo `create`
        # has no whitelist of its own.
        PERMITTED_PARAMS = %i[handle name maintainer_email description url].freeze
        private_constant :PERMITTED_PARAMS

        before :require_login!

        def handle(request, response)
          attributes = request.params[:archive].slice(*PERMITTED_PARAMS)
          archive = RepecwpHanami::Repos::ArchiveRepo.new.create(attributes)
          response.flash[:notice] = "Archive was successfully created."
          response.redirect_to("/archives/#{archive.id}")
        end
      end
    end
  end
end
