# frozen_string_literal: true

module RepecwpHanami
  module Structs
    # A RePEc archive source.
    #
    # Ported from the Rails `Archive < ActiveRecord::Base` model, which
    # declared no instance behavior of its own.
    class Archive < RepecwpHanami::DB::Struct
    end
  end
end
