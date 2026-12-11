# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Logout
      # Ported from the Rails app's `LogoutController#logout`
      # (`reset_session` + `redirect_to '/'`).
      class Logout < RepecwpHanami::Action
        def handle(request, response)
          request.session.clear
          response.redirect_to("/")
        end
      end
    end
  end
end
