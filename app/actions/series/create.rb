# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from `SeriesController#create`. `pri_handle`/`base_url`
      # are deliberately absent from `PERMITTED_PARAMS`, matching the
      # Rails `series_params` allowlist exactly.
      class Create < RepecwpHanami::Action
        include Deps["repos.series_repo"]

        before :require_authentication

        PERMITTED_PARAMS = %i[
          name provider_name provider_homepage provider_institution
          maintainer_name maintainer_email series_type handle sectionurlid
        ].freeze
        private_constant :PERMITTED_PARAMS

        def handle(request, response)
          series = series_repo.create(series_params(request))
          response.flash[:notice] = "Series was successfully created."
          response.redirect_to "/series/#{series.id}"
        end

        private

        def series_params(request)
          request.params[:series].to_h.slice(*PERMITTED_PARAMS)
        end
      end
    end
  end
end
