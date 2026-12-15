# frozen_string_literal: true

module RepecwpHanami
  module Relations
    # The `papers` table: RePEc working papers, each optionally belonging to a
    # {RepecwpHanami::Relations::Series}.
    class Papers < RepecwpHanami::DB::Relation
      schema :papers, infer: true do
        associations do
          belongs_to :series
        end
      end
    end
  end
end
