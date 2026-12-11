# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#update (`@series.update(series_params)`, then
      # `redirect_to @series, notice: '...'` on success).
      class Update < RepecwpHanami::Action
        before :require_login!

        def handle(request, response)
          id = request.params[:id].to_i
          RepecwpHanami::Repos::SeriesRepo.new.update(id, request.params[:series])
          response.flash[:notice] = "Series was successfully updated."
          response.redirect_to("/series/#{id}")
        end
      end
    end
  end
end
