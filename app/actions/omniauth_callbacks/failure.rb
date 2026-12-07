# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module OmniauthCallbacks
      # Gives `OmniAuth.config.on_failure`'s default redirect (to
      # `/auth/failure`) somewhere to land -- a bare `hanami new` app has
      # no route there, so any strategy failure (a rejected login, a
      # provider timeout, the request-phase CSRF denial) would otherwise
      # 404 (layer-mapping.md §4). Not a port of anything in the Rails
      # source, which never needed this either -- Rails' own routing
      # has no equivalent gap, since `omniauth-rails_csrf_protection`
      # (not used here) or a working login already covers the common
      # case there.
      class Failure < RepecwpHanami::Action
        def handle(request, response)
          response.flash[:notice] = "Could not authenticate you: \"#{request.params[:message]}\"."
          response.redirect_to "/"
        end
      end
    end
  end
end
