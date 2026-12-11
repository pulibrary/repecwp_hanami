# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#index (`@series = Series.all`, public). Also
      # wired as the app's root action (`root 'series#index'` in the Rails
      # app) - see config/routes.rb. Loads no data itself -
      # RepecwpHanami::Views::Series::Index does that.
      class Index < RepecwpHanami::Action
      end
    end
  end
end
