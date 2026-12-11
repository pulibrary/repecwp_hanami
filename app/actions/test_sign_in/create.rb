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
      # Writes `session[:omniauth]` the same way the real OmniAuth callback
      # (`auth/entra_id/callback`, not ported - no real OmniAuth provider is
      # configured) would, so `RepecwpHanami::Action#current_user` picks it
      # up exactly as if a real login had happened. Only routed in the test
      # env - see config/routes.rb.
      class Create < RepecwpHanami::Action
        def handle(request, response)
          response.session[:omniauth] = {
            "provider" => request.params[:provider],
            "uid" => request.params[:uid]
          }
          response.body = "OK"
        end
      end
    end
  end
end
