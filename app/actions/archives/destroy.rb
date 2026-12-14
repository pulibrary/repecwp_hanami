# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#destroy (`@archive.destroy`, then
      # `redirect_to archives_url, notice: '...'`). No view in this app ever
      # links to it (see spec/system/archives_spec.rb's comment: "there's no
      # destroy link anywhere in these views") - ported for route/API parity
      # with the Rails `resources :archives` only.
      class Destroy < RepecwpHanami::Action
        params do
          required(:id).value(:integer)
        end

        before :require_login!

        def handle(request, response)
          RepecwpHanami::Repos::ArchiveRepo.new.destroy(request.params[:id])
          response.flash[:notice] = "Archive was successfully destroyed."
          response.redirect_to("/archives")
        end
      end
    end
  end
end
