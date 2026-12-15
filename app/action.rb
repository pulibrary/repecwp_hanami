# auto_register: false
# frozen_string_literal: true

require "hanami/action"
require "dry/monads"

module RepecwpHanami
  class Action < Hanami::Action
    # Provide `Success` and `Failure` for pattern matching on operation results
    include Dry::Monads[:result]

    private

    # Ported from `ApplicationController#get_current_user!`
    # (`User.from_omniauth(session[:omniauth])`). `request.session[:omniauth]`
    # became `warden_session(request).user` once login/logout moved to
    # Warden (see config/app.rb's `Warden::Manager` comment) - Warden's
    # default (identity) serialization means `.user` here is still just the
    # plain `provider`/`uid` hash `OmniauthCallbacks::EntraId` hands
    # `.set_user`, not a hydrated struct, so this still needs its own
    # `UserRepo#from_omniauth` call, same as before.
    #
    # Deliberately *not* memoized on `self`: action instances are resolved
    # once from the app container and reused (and eventually frozen) across
    # requests, so an `@current_user` ivar here would either raise
    # `FrozenError` or, worse, leak one request's signed-in user into
    # another's.
    #
    # @return [RepecwpHanami::Structs::User, nil]
    def current_user(request)
      omniauth_hash = warden_session(request)&.user
      omniauth_hash ? RepecwpHanami::Repos::UserRepo.new.from_omniauth(omniauth_hash) : nil
    end

    # The `Warden::Proxy` `Warden::Manager` (config/app.rb) injects into
    # every request's Rack env - `nil` only if that middleware somehow isn't
    # mounted (never true outside a spec that builds a bare Rack env by
    # hand), same defensive shape as `current_user`'s own `&.`.
    #
    # @return [Warden::Proxy, nil]
    def warden_session(request)
      request.env["warden"]
    end

    # Ported from `ApplicationController#authenticate_user!` (`redirect_to
    # '/' unless @current_user`). Included via `before :require_login!` on
    # any action whose Rails controller did *not*
    # `skip_before_action :authenticate_user!` for it.
    def require_login!(request, response)
      response.redirect_to("/") unless current_user(request)
    end

    # Hanami passes whatever this returns to the paired view's `Context.new`
    # (see `RepecwpHanami::Views::Context`) - adding `response:` here (on
    # top of the `request:` the framework already supplies) is what lets the
    # Context read `response.flash`.
    def view_context_options(request, response)
      super.merge(response: response)
    end
  end
end
