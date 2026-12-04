# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from `SeriesController#index` (public). Nothing to do
      # here: {RepecwpHanami::Views::Series::Index} fetches its own data.
      # Also the root route ("/" -> `root 'series#index'` in the Rails
      # app).
      class Index < RepecwpHanami::Action
      end
    end
  end
end
