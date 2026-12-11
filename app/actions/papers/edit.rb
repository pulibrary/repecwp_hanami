# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#edit, via the same `set_paper` before_action as
      # #show. Requires login; the form itself is admin-gated (see
      # app/templates/papers/edit.html.erb), not the request.
      class Edit < RepecwpHanami::Action
        before :require_login!

        def handle(request, response)
          response[:paper] = RepecwpHanami::Repos::PaperRepo.new.get(request.params[:id].to_i)
          response[:all_series] = RepecwpHanami::Repos::SeriesRepo.new.all
        end
      end
    end
  end
end
