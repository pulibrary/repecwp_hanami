# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#create (`Paper.new(paper_params)`, then
      # `redirect_to @paper, notice: '...'` on success). There's no
      # validation layer yet (the Rails `Paper` model had none either).
      #
      # Two fields need hand-coercion the form can't express in plain
      # strings (no Rails-style automatic param type casting here - see the
      # rails-to-hanami skill's testing note): `suppress` is an HTML
      # checkbox (present with value `"true"` when checked, absent entirely
      # when unchecked - there's no hidden fallback field), and `series_id`
      # is a `<select>`'s string value.
      class Create < RepecwpHanami::Action
        # Ported from `PapersController#paper_params`'s
        # `params.require(:paper).permit(...)` - every writable Paper column
        # except `id`/`created_at`/`updated_at` is already on Rails' own
        # list, so this mainly blocks those three rather than excluding any
        # particular field (contrast with Series::Create's `pri_handle`/
        # `base_url` exclusion).
        PERMITTED_PARAMS = %i[
          title
          author1first author1mid author1last author1workplace
          author2first author2mid author2last author2workplace
          author3first author3mid author3last author3workplace
          author4first author4mid author4last author4workplace
          author5first author5mid author5last author5workplace
          abstract creationdate sectionurlid papernumber filefunction jel keywords
          suppress wpid series_id url
        ].freeze
        private_constant :PERMITTED_PARAMS

        before :require_login!

        def handle(request, response)
          attributes = request.params[:paper].slice(*PERMITTED_PARAMS)
          attributes[:suppress] = attributes[:suppress] == "true"
          attributes[:series_id] = attributes[:series_id]&.to_i

          paper = RepecwpHanami::Repos::PaperRepo.new.create(attributes)
          response.flash[:notice] = "Paper was successfully created."
          response.redirect_to("/papers/#{paper.id}")
        end
      end
    end
  end
end
