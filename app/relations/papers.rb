# frozen_string_literal: true

module RepecwpHanami
  module Relations
    # The `papers` table: individual working papers, each optionally
    # belonging to a {Series}.
    #
    # Ported from the Rails `Paper < ActiveRecord::Base` model
    # (app/models/paper.rb in the source Rails app), which declared
    # `belongs_to :series`.
    #
    # @see RepecwpHanami::Repos::PaperRepo
    # @see RepecwpHanami::Structs::Paper
    # @see RepecwpHanami::Relations::Series
    class Papers < RepecwpHanami::DB::Relation
      schema :papers, infer: true do
        associations do
          belongs_to :series
        end
      end
    end
  end
end
