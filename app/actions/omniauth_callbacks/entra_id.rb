# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module OmniauthCallbacks
      # Ported from the Rails app's `OmniauthCallbacksController#entra_id`.
      # By the time this action runs, the `OmniAuth::Builder` middleware
      # (config/app.rb) has already completed the OAuth2 exchange with
      # Entra ID and stashed the result in `request.env["omniauth.auth"]`.
      class EntraId < RepecwpHanami::Action
        def handle(request, response)
          auth = request.env["omniauth.auth"]
          omniauth_hash = {
            "provider" => auth&.provider,
            "uid" => auth&.extra&.raw_info&.unique_name&.partition("@princeton.edu")&.first
          }

          user = RepecwpHanami::Repos::UserRepo.new.from_omniauth(omniauth_hash)
          request.session.clear

          if user
            response.session[:omniauth] = omniauth_hash
            response.flash[:notice] = "Successfully authenticated from your Princeton account."
          else
            response.flash[:notice] = "You are not authorized to manage this application"
          end

          response.redirect_to("/")
        end
      end
    end
  end
end
