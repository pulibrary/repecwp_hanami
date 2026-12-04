# frozen_string_literal: true

require "dry/types"

module RepecwpHanami
  Types = Dry.Types(default: :strict)

  # Shared `dry-types` constants for this app, layered over `Dry.Types(default: :strict)`.
  module Types
    # Define your custom types here
  end
end
