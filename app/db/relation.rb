# frozen_string_literal: true

require "hanami/db/relation"

module RepecwpHanami
  module DB
    # Base class for every relation under `app/relations/`.
    #
    # @abstract Subclass and call `schema` to define a table's relation.
    class Relation < Hanami::DB::Relation
    end
  end
end
