# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module TestSignIn
      # Test-only backdoor, standing in for a real login in specs (see
      # `spec/support/authentication.rb`'s `sign_in(user)` helper) - a real
      # request through the actual Rack session middleware, since
      # Capybara's rack_test driver can't stub session state directly the
      # way a controller/action test could.
      #
      # Calls `warden_session(request).set_user` the same way the real
      # OmniAuth callback (`OmniauthCallbacks::EntraId`) does, so
      # `RepecwpHanami::Action#current_user` picks it up exactly as if a
      # real login had happened. Only routed in the test env - see
      # config/routes.rb.
      class Create < RepecwpHanami::Action
        def handle(request, response)
          warden_session(request).set_user({
            "provider" => request.params[:provider],
            "uid" => request.params[:uid]
          })
          response.body = "OK"
        end
      end
    end
  end
end
