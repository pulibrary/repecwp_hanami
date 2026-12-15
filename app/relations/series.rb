# frozen_string_literal: true

module RepecwpHanami
  module Relations
    # The `series` table: a RePEc working paper series, with many {RepecwpHanami::Relations::Papers}.
    class Series < RepecwpHanami::DB::Relation
      schema :series, infer: true do
        associations do
          has_many :papers
        end
      end
    end
  end
end
