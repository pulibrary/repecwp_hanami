# frozen_string_literal: true

require "hanami/db/repo"

module RepecwpHanami
  # Shared ROM/Sequel base classes (`Relation`, `Repo`, `Struct`) that
  # `app/relations`, `app/repos`, and `app/structs` subclass.
  module DB
    # Base class for every repo under `app/repos/`.
    #
    # @abstract Subclass to add query/persistence methods for a relation.
    #   The root relation is inferred from the class name (e.g.
    #   `UserRepo` infers `:users`) and exposed as a same-named reader
    #   method (e.g. `users`) inside the subclass.
    class Repo < Hanami::DB::Repo
    end
  end
end
