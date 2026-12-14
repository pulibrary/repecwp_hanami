# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#update (`@series.update(series_params)`, then
      # `redirect_to @series, notice: '...'` on success).
      class Update < RepecwpHanami::Action
        # Same whitelist as Create - see its comment on why `pri_handle`/
        # `base_url` are deliberately excluded.
        PERMITTED_PARAMS = %i[
          name provider_name provider_homepage provider_institution maintainer_name
          maintainer_email series_type handle sectionurlid
        ].freeze
        private_constant :PERMITTED_PARAMS

        before :require_login!

        def handle(request, response)
          id = request.params[:id].to_i
          attributes = request.params[:series].slice(*PERMITTED_PARAMS)
          RepecwpHanami::Repos::SeriesRepo.new.update(id, attributes)
          response.flash[:notice] = "Series was successfully updated."
          response.redirect_to("/series/#{id}")
        end
      end
    end
  end
end
