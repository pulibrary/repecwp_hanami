# frozen_string_literal: true

require "hanami"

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
