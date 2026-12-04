# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from `SeriesController#edit`.
      class Edit < RepecwpHanami::Action
        before :require_authentication
      end
    end
  end
end
