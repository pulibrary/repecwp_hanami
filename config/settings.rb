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
  end
end
