# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # There's no validation layer yet.
      #
      # Two fields need hand-coercion the form can't express in plain
      # strings (see the rails-to-hanami skill's testing note): `suppress`
      # is an HTML checkbox (present with value `"true"` when checked,
      # absent entirely when unchecked - there's no hidden fallback field),
      # and `series_id` is a `<select>`'s string value.
      class Create < RepecwpHanami::Action
        # Every writable Paper column except `id`/`created_at`/`updated_at`
        # is permitted, so this mainly blocks those three rather than
        # excluding any particular field (contrast with Series::Create's
        # `pri_handle`/`base_url` exclusion). Hanami's params validation DSL
        # (see https://hanamirb.org/learn/hanami/v3.0/actions/parameters)
        # doubles as that allowlist: `:bool`/`:integer` are coerced from the
        # form's raw strings automatically, so no hand-written
        # `suppress`/`series_id` coercion is needed here.
        params do
          required(:paper).hash do
            optional(:title).value(:string)
            optional(:author1first).value(:string)
            optional(:author1mid).value(:string)
            optional(:author1last).value(:string)
            optional(:author1workplace).value(:string)
            optional(:author2first).value(:string)
            optional(:author2mid).value(:string)
            optional(:author2last).value(:string)
            optional(:author2workplace).value(:string)
            optional(:author3first).value(:string)
            optional(:author3mid).value(:string)
            optional(:author3last).value(:string)
            optional(:author3workplace).value(:string)
            optional(:author4first).value(:string)
            optional(:author4mid).value(:string)
            optional(:author4last).value(:string)
            optional(:author4workplace).value(:string)
            optional(:author5first).value(:string)
            optional(:author5mid).value(:string)
            optional(:author5last).value(:string)
            optional(:author5workplace).value(:string)
            optional(:abstract).value(:string)
            optional(:creationdate).value(:string)
            optional(:sectionurlid).value(:string)
            optional(:papernumber).value(:string)
            optional(:filefunction).value(:string)
            optional(:jel).value(:string)
            optional(:keywords).value(:string)
            optional(:suppress).value(:bool)
            optional(:wpid).value(:integer)
            optional(:series_id).value(:integer)
            optional(:url).value(:string)
          end
        end

        before :require_login!

        def handle(request, response)
          attributes = request.params[:paper]
          # `suppress` is an HTML checkbox - absent entirely from the
          # request when unchecked, rather than coerced to `false` by the
          # schema above (an absent `optional` key just doesn't appear in
          # the hash at all). Force it to a real boolean either way.
          attributes[:suppress] = attributes[:suppress] == true

          paper = RepecwpHanami::Repos::PaperRepo.new.create(attributes)
          response.flash[:notice] = "Paper was successfully created."
          response.redirect_to("/papers/#{paper.id}")
        end
      end
    end
  end
end
