# auto_register: false
# frozen_string_literal: true

require "dry/operation"

module RepecwpHanami
  # Base class for every operation under `app/operations/`.
  #
  # @abstract Subclass and define `#call`, using `step` to unwrap
  #   collaborator results and short-circuit on the first
  #   `Dry::Monads::Result::Failure`. The framework wraps `#call`'s own
  #   return value in `Success` automatically -- don't wrap it again.
  class Operation < Dry::Operation
  end
end
