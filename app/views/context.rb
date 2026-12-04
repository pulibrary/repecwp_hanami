# frozen_string_literal: true

module RepecwpHanami
  # Namespace for every `Views::*` presenter (paired 1:1 with a resource
  # under `app/templates/**`) plus the shared {RepecwpHanami::Views::Context}
  # and {RepecwpHanami::Views::Helpers}. See {RepecwpHanami::View} for the
  # common base class every presenter inherits from.
  module Views
    # Mixed into every template's rendering `Scope` automatically, by
    # naming convention. Kept to what `Hanami::View::Context` already
    # provides for free (`content_for`, `flash`, `routes`, `session`,
    # `csrf_token`) -- no repo/DB lookups belong here (see
    # layer-mapping.md §4's "mistake to skip, not repeat": an early cut
    # of the reference migration put `current_user` here and had to move
    # it to a View `expose` instead).
    class Context < Hanami::View::Context
    end
  end
end
