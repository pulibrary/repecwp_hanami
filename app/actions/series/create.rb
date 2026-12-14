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
        # be settable straight from a form submission. Without this
        # whitelist, a plain repo `create` would happily write both, along
        # with `id`/`created_at`/`updated_at`.
        PERMITTED_PARAMS = %i[
          name provider_name provider_homepage provider_institution maintainer_name
          maintainer_email series_type handle sectionurlid
        ].freeze
        private_constant :PERMITTED_PARAMS

        before :require_login!

        def handle(request, response)
          attributes = request.params[:series].slice(*PERMITTED_PARAMS)
          series = RepecwpHanami::Repos::SeriesRepo.new.create(attributes)
          response.flash[:notice] = "Series was successfully created."
          response.redirect_to("/series/#{series.id}")
        end
      end
    end
  end
end
