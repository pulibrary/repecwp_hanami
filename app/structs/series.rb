# frozen_string_literal: true

module RepecwpHanami
  module Structs
    # A RePEc working paper series, with many {RepecwpHanami::Structs::Paper}s.
    #
    # Ported from the Rails `Series < ActiveRecord::Base` model, which declared
    # no instance behavior of its own.
    class Series < RepecwpHanami::DB::Struct
    end
  end
end
