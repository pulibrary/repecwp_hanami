# frozen_string_literal: true

require "hanami/db/struct"

module RepecwpHanami
  module DB
    # Base class for every struct under `app/structs/`.
    #
    # @abstract Subclass to add pure, read-only instance methods over a
    #   relation's attributes. Structs are immutable: anything that needs
    #   to persist state belongs on a repo or operation instead.
    class Struct < Hanami::DB::Struct
    end
  end
end
