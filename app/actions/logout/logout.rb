# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Logout
      # Ported from the Rails app's `LogoutController#logout`
      # (`reset_session` + `redirect_to '/'`). `warden_session(request)
      # .logout` - Warden's own idiom for clearing just the signed-in user
      # (config/app.rb's `Warden::Manager` comment) - replaces the old
      # `request.session.clear`, which indiscriminately wiped the *entire*
      # session (including, incidentally, Hanami's own CSRF token key).
      class Logout < RepecwpHanami::Action
        def handle(request, response)
          warden_session(request)&.logout
          response.redirect_to("/")
        end
      end
    end
  end
end
