# frozen_string_literal: true

require "hanami"
require "warden"
require "omniauth"
require "omniauth-entra-id"

module RepecwpHanami
  class App < Hanami::App
    # app/assets/ now exists (hanami-assets, added to the Gemfile),
    # which auto-registers Hanami's own assets provider -- superseding
    # the plain Rack::Static mount this app used before hanami-assets
    # existed (layer-mapping.md §14 vs. §18). No manual middleware is
    # needed to serve compiled assets.

    # Sessions aren't on by default, even in a full `hanami new`
    # (layer-mapping.md §15) -- needed here for `response.flash` (the
    # Rails `notice` pattern) and so Warden has somewhere to persist the
    # logged-in uid across requests. This also auto-enables Hanami's own
    # CSRF protection (`csrf_protection` defaults to `sessions.enabled?`),
    # which `Hanami::Helpers::FormHelper#form_for` already satisfies on
    # its own by emitting a hidden `_csrf_token` field once sessions are
    # enabled -- no template changes needed for that.
    config.actions.sessions = :cookie, {secret: Hanami.app.settings.session_secret}

    # Replaces Devise/OmniAuth (layer-mapping.md §4).
    #
    # Serialize by `uid` (not the whole struct) so the session cookie only
    # ever has to Marshal a String, and so `serialize_from_session` goes
    # through the same `UserRepo#find_by_uid` lookup `set_current_user`
    # already does -- one source of truth for "uid -> current user".
    Warden::Manager.serialize_into_session(&:uid)
    Warden::Manager.serialize_from_session { |uid| Hanami.app["repos.user_repo"].find_by_uid(uid) }

    config.middleware.use Warden::Manager

    # Real Entra ID (Azure AD) SSO, same strategy/env-var names as the
    # Rails app's config/initializers/omniauth.rb. Left configured even
    # with no real credentials set (settings default to nil) -- the
    # strategy only raises once an actual request reaches it, not at
    # boot (layer-mapping.md §4).
    config.middleware.use OmniAuth::Builder do
      provider :entra_id,
               client_id: Hanami.app.settings.entra_client_id,
               client_secret: Hanami.app.settings.entra_client_secret,
               tenant_id: Hanami.app.settings.entra_tenant_id
    end

    # A PATCH/PUT/DELETE `<form>` (no real HTTP verb besides GET/POST
    # exists in HTML) submits as POST with a hidden `_method` field --
    # `Hanami::Helpers::FormHelper#form_for` already generates that field
    # for `method: "patch"`/`"delete"` (layer-mapping.md §17). This
    # middleware is what actually rewrites the request's HTTP method from
    # it, the same job Rails' own middleware stack does by default.
    config.middleware.use Rack::MethodOverride

    # Vue's runtime template compiler (needed to mount onto #app's
    # server-rendered innerHTML -- see app/assets/js/app.js and
    # config/assets.js's vue alias) turns templates into callable
    # functions via `new Function(...)`, which Hanami's default CSP
    # `script_src` ('self' only) blocks outright (layer-mapping.md §18).
    config.actions.content_security_policy[:script_src] += " 'unsafe-eval'"

    # Chrome enforces CSP's `form_action` across a form submission's
    # *entire* redirect chain, not just the initial (same-origin) target
    # -- so the Login form's POST to `/auth/entra_id`, which 302s straight
    # to Entra ID, gets silently blocked by the default `form_action:
    # 'self'` the instant it leaves this origin. Firefox doesn't enforce
    # this, so the `js: true` system-spec suite (headless Firefox) can't
    # catch a regression here (layer-mapping.md §4/§18).
    config.actions.content_security_policy[:form_action] += " https://login.microsoftonline.com"
  end
end
