# frozen_string_literal: true

module RepecwpHanami
  module Relations
    # The `archives` table: RePEc archive sources.
    class Archives < RepecwpHanami::DB::Relation
      schema :archives, infer: true
    end
  end
end
