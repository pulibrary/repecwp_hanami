# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#index (`@papers = Paper.all`). Requires login -
      # unlike archives/series, `:index` is *not* in papers#index's
      # `skip_before_action :authenticate_user!, only: [:show]` list.
      class Index < RepecwpHanami::Action
        before :require_login!

        def handle(_request, response)
          response[:papers] = RepecwpHanami::Repos::PaperRepo.new.all
        end
      end
    end
  end
end
