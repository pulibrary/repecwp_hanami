# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#destroy (`@series.destroy`, then
      # `redirect_to series_index_url, notice: '...'`). No view in this app
      # ever links to it (see spec/system/series_spec.rb's comment: "there's
      # no destroy link anywhere in these views") - ported for route/API
      # parity with the Rails `resources :series` only.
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
