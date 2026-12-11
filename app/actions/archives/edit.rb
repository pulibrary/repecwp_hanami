# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#edit (relies on the same `set_archive`
      # before_action as #show). Requires login; the request itself isn't
      # admin-gated, only the form markup is (see
      # app/templates/archives/edit.html.erb's `current_user&.admin?`) -
      # matches spec/system/archives_spec.rb's "renders a blank edit page
      # for a signed-in non-admin" example.
      class Edit < RepecwpHanami::Action
        before :require_login!

        def handle(request, response)
          response[:archive] = RepecwpHanami::Repos::ArchiveRepo.new.get(request.params[:id].to_i)
        end
      end
    end
  end
end
