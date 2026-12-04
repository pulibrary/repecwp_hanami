# frozen_string_literal: true

module RepecwpHanami
  module Structs
    # A persisted RePEc archive.
    #
    # Ported from the Rails `Archive < ActiveRecord::Base` model, which
    # had no custom instance methods -- the Dry::Struct-generated
    # attribute readers (`#id`, `#name`, `#handle`, `#maintainer_email`,
    # `#description`, `#url`, `#created_at`, `#updated_at`) are the whole
    # of its public interface.
    class Archive < RepecwpHanami::DB::Struct
    end
  end
end
