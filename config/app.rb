# frozen_string_literal: true

require "hanami"
require "omniauth"
require "omniauth-entra-id"

module RepecwpHanami
  class App < Hanami::App
    # Session storage for the OmniAuth-backed auth flow ported from Rails'
    # `ApplicationController#get_current_user!` (`session[:omniauth]`). Rails
    # got its secret from `secret_key_base`; here it's read from
    # `SESSION_SECRET`, with a development/test fallback so `bin/dev` and
    # `bundle exec rspec` work without any extra setup.
    config.actions.sessions = :cookie, {
      secret: ENV.fetch("SESSION_SECRET", "a" * 64)
    }

    # Ported from the Rails app's config/initializers/omniauth.rb. Mounted
    # as plain Rack middleware (Hanami has no Devise/OmniAuth DSL of its
    # own) - `config.middleware.use` runs this *after* the session
    # middleware above (see Hanami::Slice's router-building code), so
    # `env['rack.session']` already exists by the time OmniAuth needs it.
    # This only registers the strategy; the actual request/callback
    # handling is routed in config/routes.rb +
    # app/actions/omniauth_callbacks/*.rb.
    config.middleware.use OmniAuth::Builder do
      provider :entra_id, {
        client_id: ENV["ENTRA_CLIENT_ID"],
        client_secret: ENV["ENTRA_CLIENT_SECRET"],
        tenant_id: ENV["ENTRA_TENANT_ID"]
      }
    end

    # Ported from the Rails app's config/initializers/content_security_policy.rb
    # `form-action` directive. OmniAuth's request phase (`/auth/entra_id`,
    # POSTed - see the data-method handler in app/assets/js/app.js) 302s
    # straight to Microsoft's login page once real provider credentials are
    # set; Chrome (unlike Firefox) enforces `form-action` across a form
    # submission's *entire* redirect chain, not just its own same-origin
    # target, and would otherwise silently block that redirect.
    config.actions.content_security_policy[:form_action] += " https://login.microsoftonline.com"

    # Ported from the Rails app's config/initializers/content_security_policy.rb
    # (`policy.script_src :self, :unsafe_eval` and
    # `policy.script_src_attr :unsafe_inline`). Vue mounts onto `#app`'s
    # existing server-rendered HTML (see app/assets/js/app.js) by compiling
    # that markup into a render function at runtime via `new Function(...)`,
    # which needs `unsafe-eval` - without it the browser blocks the call and
    # the whole Vue/lux-design-system UI (including the "RDF Files" menu)
    # silently never mounts. Separately, `script-src-attr` governs inline
    # event-handler attributes specifically (the papers index's Destroy link
    # relies on a plain `onclick="..."` - see app/templates/papers/index.html.erb)
    # - without `unsafe-inline` there, the browser silently drops that handler.
    config.actions.content_security_policy[:script_src] = "'self' 'unsafe-eval'"
    config.actions.content_security_policy[:script_src_attr] = "'unsafe-inline'"
  end
end
