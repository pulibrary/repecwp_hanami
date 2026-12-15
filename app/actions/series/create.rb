# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#create (`Series.new(series_params)`, then
      # `redirect_to @series, notice: '...'` on success). There's no
      # validation layer yet (the Rails `Series` model had none either).
      class Create < RepecwpHanami::Action
        # Ported from `SeriesController#series_params`'s
        # `params.require(:series).permit(...)` - notably *excludes*
        # `pri_handle` and `base_url`, on purpose: `pri_handle` feeds the
        # legacy RDF alias/identity, and `base_url` feeds every one of this
        # series' papers' download URL (see
        # RepecwpHanami::Structs::Paper#format_file_url), so neither should
        # be settable straight from a form submission. Hanami's params
        # validation DSL (see
        # https://hanamirb.org/learn/hanami/v3.0/actions/parameters) doubles
        # as the allowlist: only keys declared below ever appear in
        # `request.params[:series]`, so a plain repo `create` can't be
        # handed `pri_handle`/`base_url`/`id`/`created_at`/`updated_at`.
        params do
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
          attributes = request.params[:series]
          series = RepecwpHanami::Repos::SeriesRepo.new.create(attributes)
          response.flash[:notice] = "Series was successfully created."
          response.redirect_to("/series/#{series.id}")
        end
      end
    end
  end
end
