# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from series#edit (relies on the same `set_series`
      # before_action as #show). `series` is expected to come from the
      # edit action's own exposure of the same name.
      class Edit < RepecwpHanami::View
        expose :series
      end
    end
  end
end
