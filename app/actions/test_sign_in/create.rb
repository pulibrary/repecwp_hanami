# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module TestSignIn
      # Test-only backdoor, standing in for the Rails app's
      # `sign_in(user)` spec helper (`spec/support/authentication.rb`),
      # which stubbed `ApplicationController#session` directly - not
      # possible here, since Capybara's rack_test driver sends real
      # requests through the actual Rack session middleware rather than
      # instantiating actions itself.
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
