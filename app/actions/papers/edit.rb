# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#edit, via the same `set_paper` before_action as
      # #show. Requires login; the form itself is admin-gated (see
      # app/templates/papers/edit.html.erb), not the request. Loads no data
      # itself - RepecwpHanami::Views::Papers::Edit does that.
      class Edit < RepecwpHanami::Action
        before :require_login!
      end
    end
  end
end
