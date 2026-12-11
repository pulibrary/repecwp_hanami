# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#new (`@paper = Paper.new`). Requires login; the
      # view always renders a blank form and loads its own `all_series` to
      # build the Series `<select>` - see RepecwpHanami::Views::Papers::New's
      # comment.
      class New < RepecwpHanami::Action
        before :require_login!
      end
    end
  end
end
