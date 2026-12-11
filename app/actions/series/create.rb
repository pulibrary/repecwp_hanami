# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#create (`Series.new(series_params)`, then
      # `redirect_to @series, notice: '...'` on success). There's no
      # validation layer yet (the Rails `Series` model had none either).
      class Create < RepecwpHanami::Action
        before :require_login!

        def handle(request, response)
          series = RepecwpHanami::Repos::SeriesRepo.new.create(request.params[:series])
          response.flash[:notice] = "Series was successfully created."
          response.redirect_to("/series/#{series.id}")
        end
      end
    end
  end
end
