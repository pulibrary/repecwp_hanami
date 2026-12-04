# frozen_string_literal: true

# Ported from spec/support/authentication.rb in the Rails app, which stubbed
# ApplicationController#session with a fake OmniAuth session hash. There is
# no controller/action layer, and no Warden/OmniAuth wiring, in this Hanami
# app yet (see references/layer-mapping.md §4 in the rails-to-hanami skill),
# so there is nothing real to stub a session onto. This placeholder makes
# that gap explicit -- every spec/system example that calls it is already
# marked `pending`, so this raising is expected, not a bug.
def sign_in(_user)
  raise NotImplementedError,
        "no Warden/OmniAuth session layer exists yet -- see spec/system pending notes"
end
