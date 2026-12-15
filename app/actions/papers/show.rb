# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # This action is public (no login required). Loads no data itself -
      # RepecwpHanami::Views::Papers::Show does that.
      class Show < RepecwpHanami::Action
      end
    end
  end
end
