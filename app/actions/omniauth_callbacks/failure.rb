# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module OmniauthCallbacks
      # OmniAuth's own failure redirect (`OmniAuth::FailureEndpoint`'s
      # default `on_failure` hook) lands here whenever a strategy fails -
      # a rejected CSRF check, a denied/cancelled login, a provider
      # timeout.
      class Failure < RepecwpHanami::Action
        def handle(request, response)
          response.flash[:notice] = "Could not authenticate you: \"#{request.params[:message]}\"."
          response.redirect_to("/")
        end
      end
    end
  end
end
