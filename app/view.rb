# frozen_string_literal: true

module RepecwpHanami
  # Base class for every `Views::*` presenter.
  #
  # Mixes in {RepecwpHanami::Views::Helpers} directly (rather than relying
  # solely on template `Scope` resolution) so pure helpers are callable
  # from an `expose` block too, not just from templates -- see
  # layer-mapping.md §7 for why `Helpers` alone, mixed only into
  # `Hanami::View::Scope`, isn't enough for that case.
  class View < Hanami::View
    include RepecwpHanami::Views::Helpers

    # No auth layer (Warden/OmniAuth) exists yet -- see
    # spec/system/*_spec.rb's "no auth layer" pending notes -- so every
    # view's `@current_user&.admin?` conditionals resolve against a
    # permanent guest by default. The keyword parameter (rather than a
    # no-arg block) is deliberate: per layer-mapping.md §3, a no-arg
    # `expose` block always runs and ignores whatever input was passed,
    # but a block *with* a matching keyword parameter picks up an input
    # value of the same name when one is given. This keeps the
    # placeholder honest about "no auth layer" today, while already
    # matching the shape a future `before :current_user` action hook
    # will use (`response[:current_user] = ...`, forwarded to the view as
    # the `current_user:` input) -- and lets specs exercise the
    # admin-only branches without monkeypatching the view class.
    #
    # `layout: true` is required, not optional: the shared `app` layout
    # (which reads `current_user` to decide the menu's Login/Logout item)
    # only sees exposures declared this way -- see layer-mapping.md §7.
    expose(:current_user, layout: true) { |current_user: nil| current_user }
  end
end
