# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#new (`@series = Series.new`). Requires login; the
      # view always renders a blank form regardless of who's signed in - see
      # RepecwpHanami::Views::Series::New's comment.
      class New < RepecwpHanami::Action
        before :require_login!

        def handle(*); end
      end
    end
  end
end
