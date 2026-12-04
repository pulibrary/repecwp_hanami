# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from `SeriesController#destroy`. Not linked to from any
      # view, same as {RepecwpHanami::Actions::Archives::Destroy}.
      class Destroy < RepecwpHanami::Action
        include Deps["repos.series_repo"]

        before :require_authentication

        def handle(request, response)
          series_repo.delete(request.params[:id].to_i)
          response.flash[:notice] = "Series was successfully destroyed."
          response.redirect_to "/series"
        end
      end
    end
  end
end
