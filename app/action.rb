# auto_register: false
# frozen_string_literal: true

require "hanami/action"
require "dry/monads"

# The Repecwp Hanami application -- a Hanami 3 port of the Rails `repecwp`
# app's models (see claude_conversion.txt for the conversion notes).
module RepecwpHanami
  # Base class for every action under `app/actions/`.
  #
  # @abstract Subclass per controller/verb (e.g. `Actions::Papers::Show`)
  #   and define `#handle`.
  class Action < Hanami::Action
    # Provide `Success` and `Failure` for pattern matching on operation results
    include Dry::Monads[:result]
  end
end
