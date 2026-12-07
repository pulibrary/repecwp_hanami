# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module OmniauthCallbacks
      # Ported from `OmniauthCallbacksController#entra_id`. Builds the
      # same `{"provider" => ..., "uid" => ...}` hash the Rails source
      # did -- `uid` here is the Entra ID token's `unique_name` claim (a
      # UPN like `netid@princeton.edu`) with the Princeton domain
      # stripped, not the raw `auth_hash.uid` omniauth-entra-id itself
      # provides -- then looks the user up by it via
      # `UserRepo#from_omniauth`.
      #
      # Logging the user in is just `warden_session(request).set_user`;
      # config/app.rb's `serialize_into_session`/`serialize_from_session`
      # already handle persisting/reloading the signed-in user across
      # requests by uid, so there's no `session[:omniauth]` hash to stash
      # and re-look-up on every request the way the Rails source did.
      class EntraId < RepecwpHanami::Action
        include Deps["repos.user_repo"]

        def handle(request, response)
          user = user_repo.from_omniauth(omniauth_hash(request.env["omniauth.auth"]))

          if user
            warden_session(request).set_user(user)
            response.flash[:notice] = "Successfully authenticated from your Princeton account."
          else
            response.flash[:notice] = "You are not authorized to manage this application"
          end

          response.redirect_to "/"
        end

        private

        def omniauth_hash(auth_hash)
          {
            "provider" => auth_hash&.provider,
            "uid" => auth_hash&.extra&.raw_info&.unique_name&.partition("@princeton.edu")&.first
          }
        end
      end
    end
  end
end
