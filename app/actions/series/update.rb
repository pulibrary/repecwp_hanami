# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#update (`@series.update(series_params)`, then
      # `redirect_to @series, notice: '...'` on success).
      class Update < RepecwpHanami::Action
        # Same whitelist/validation as Create - see its comment on why
        # `pri_handle`/`base_url` are deliberately excluded.
        params do
          required(:id).value(:integer)
          required(:series).hash do
            optional(:name).value(:string)
            optional(:provider_name).value(:string)
            optional(:provider_homepage).value(:string)
            optional(:provider_institution).value(:string)
            optional(:maintainer_name).value(:string)
            optional(:maintainer_email).value(:string)
            optional(:series_type).value(:string)
            optional(:handle).value(:string)
            optional(:sectionurlid).value(:string)
          end
        end

        before :require_login!

        def handle(request, response)
          id = request.params[:id]
          attributes = request.params[:series]
          RepecwpHanami::Repos::SeriesRepo.new.update(id, attributes)
          response.flash[:notice] = "Series was successfully updated."
          response.redirect_to("/series/#{id}")
        end
      end
    end
  end
end
