# frozen_string_literal: true

module RepecwpHanami
  class Settings < Hanami::Settings
    # A committed, dev-only default -- same spirit as this app's committed
    # `DATABASE_URL` for sqlite (layer-mapping.md §15). Override via the
    # `SESSION_SECRET` env var for anything that leaves this machine.
    # `Rack::Session::Cookie`'s encryptor enforces a hard >= 64 byte
    # minimum at boot time (a crash, not a warning, if violated).
    setting :session_secret,
            default: "repecwp_hanami development only secret -- do not use this value anywhere else",
            constructor: Types::String

    # Same env var names as the Rails app's config/initializers/omniauth.rb
    # (ENTRA_CLIENT_ID/ENTRA_CLIENT_SECRET/ENTRA_TENANT_ID). Left unset by
    # default -- `OmniAuth::Strategies::EntraId#client` only raises once an
    # actual request reaches the request/callback phase, not at boot, so
    # dev/test without real credentials still boots fine.
    setting :entra_client_id, constructor: Types::String.optional
    setting :entra_client_secret, constructor: Types::String.optional
    setting :entra_tenant_id, constructor: Types::String.optional
  end
end
