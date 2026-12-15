# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Logout
      # `warden_session(request).logout` - Warden's own idiom for clearing
      # just the signed-in user (config/app.rb's `Warden::Manager` comment)
      # - clears only that, rather than wiping the *entire* session
      # (including, incidentally, Hanami's own CSRF token key).
      class Logout < RepecwpHanami::Action
        def handle(request, response)
          warden_session(request)&.logout
          response.redirect_to("/")
        end
      end
    end
  end
end
