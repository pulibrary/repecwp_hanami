# frozen_string_literal: true

module RepecwpHanami
  module Structs
    # A persisted RePEc working paper series.
    #
    # Ported from the Rails `Series < ActiveRecord::Base` model, which
    # had no custom instance methods beyond its `has_many :papers`
    # association. When loaded via
    # {RepecwpHanami::Repos::SeriesRepo#get_with_papers}, this struct also
    # carries a `#papers` attribute: an `Array<RepecwpHanami::Structs::Paper>`.
    class Series < RepecwpHanami::DB::Struct
    end
  end
end
