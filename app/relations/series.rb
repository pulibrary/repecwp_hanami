# frozen_string_literal: true

module RepecwpHanami
  module Relations
    # The `series` table: a RePEc working paper series (e.g. an
    # institution's discussion paper series), which has many {Papers}.
    #
    # Ported from the Rails `Series < ActiveRecord::Base` model
    # (app/models/series.rb in the source Rails app), which declared
    # `has_many :papers`.
    #
    # Note: "series" is its own plural in English, so this relation's
    # table name, class name, and the Rails controller it came from are
    # all spelled the same way, singular and plural alike.
    #
    # @see RepecwpHanami::Repos::SeriesRepo
    # @see RepecwpHanami::Structs::Series
    # @see RepecwpHanami::Relations::Papers
    class Series < RepecwpHanami::DB::Relation
      schema :series, infer: true do
        associations do
          has_many :papers
        end
      end
    end
  end
end
