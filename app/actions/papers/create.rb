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
        before :require_login!

        def handle(request, response)
          attributes = request.params[:paper].dup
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
