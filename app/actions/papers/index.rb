# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#index (`@papers = Paper.all`). Requires login -
      # unlike archives/series, `:index` is *not* in papers#index's
      # `skip_before_action :authenticate_user!, only: [:show]` list. Loads
      # no data itself - RepecwpHanami::Views::Papers::Index does that.
      class Index < RepecwpHanami::Action
        before :require_login!
      end
    end
  end
end
