# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#new (`@archive = Archive.new`). Requires login
      # (not in `skip_before_action :authenticate_user!, only: [:show, :index]`),
      # though the view itself always renders a blank form regardless of who's
      # signed in - see RepecwpHanami::Views::Archives::New's comment.
      class New < RepecwpHanami::Action
        before :require_login!

        def handle(*); end
      end
    end
  end
end
