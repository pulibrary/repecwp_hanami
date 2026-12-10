# frozen_string_literal: true

module RepecwpHanami
  module Relations
    # The `archives` table: RePEc archive sources.
    #
    # Ported from the Rails `Archive < ActiveRecord::Base` model, which declared
    # no behavior of its own.
    class Archives < RepecwpHanami::DB::Relation
      schema :archives, infer: true
    end
  end
end
