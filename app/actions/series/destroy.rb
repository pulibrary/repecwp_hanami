# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # No view in this app ever links to it (see spec/system/series_spec.rb's
      # comment: "there's no destroy link anywhere in these views") - this
      # exists for route/API parity only.
      class Destroy < RepecwpHanami::Action
        params do
          required(:id).value(:integer)
        end

        before :require_login!

        def handle(request, response)
          RepecwpHanami::Repos::SeriesRepo.new.destroy(request.params[:id])
          response.flash[:notice] = "Series was successfully destroyed."
          response.redirect_to("/series")
        end
      end
    end
  end
end
