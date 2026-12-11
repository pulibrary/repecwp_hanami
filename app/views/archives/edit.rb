# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from archives#edit (relies on the same `set_archive`
      # before_action as #show).
      class Edit < RepecwpHanami::View
        expose :archive
      end
    end
  end
end
