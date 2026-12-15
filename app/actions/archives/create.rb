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
        # `params.require(:archive).permit(...)` - Hanami's params
        # validation DSL (see
        # https://hanamirb.org/learn/hanami/v3.0/actions/parameters) doubles
        # as the allowlist here: only keys declared below ever appear in
        # `request.params[:archive]`, so a client can't set
        # `id`/`created_at`/`updated_at` directly, or anything else that
        # happens to be a real column.
        params do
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
          attributes = request.params[:archive]
          archive = RepecwpHanami::Repos::ArchiveRepo.new.create(attributes)
          response.flash[:notice] = "Archive was successfully created."
          response.redirect_to("/archives/#{archive.id}")
        end
      end
    end
  end
end
