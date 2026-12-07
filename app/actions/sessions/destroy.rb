# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Sessions
      # Ported from `LogoutController#logout` (`reset_session` + redirect
      # to `/`). `warden_session(...)&.logout` clears the Warden-managed
      # part of the session (the signed-in uid); there's nothing else in
      # this app's session to reset beyond that.
      class Destroy < RepecwpHanami::Action
        def handle(request, response)
          warden_session(request)&.logout
          response.redirect_to "/"
        end
      end
    end
  end
end
