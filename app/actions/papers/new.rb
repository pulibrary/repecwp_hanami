# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from `PapersController#new`.
      class New < RepecwpHanami::Action
        before :require_authentication
      end
    end
  end
end
