# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module OmniauthCallbacks
      # OmniAuth's own failure redirect (`OmniAuth::FailureEndpoint`'s
      # default `on_failure` hook) lands here whenever a strategy fails -
      # a rejected CSRF check, a denied/cancelled login, a provider
      # timeout. Not present in the Rails app (Rails never needed a route
      # for it - Rails controllers 404 the same way without one, so this
      # gap wasn't visible there until a failure actually happened).
      class Failure < RepecwpHanami::Action
        def handle(request, response)
          response.flash[:notice] = "Could not authenticate you: \"#{request.params[:message]}\"."
          response.redirect_to("/")
        end
      end
    end
  end
end
