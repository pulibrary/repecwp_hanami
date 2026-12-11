# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#index (`@series = Series.all`, public). Also
      # wired as the app's root action (`root 'series#index'` in the Rails
      # app) - see config/routes.rb.
      class Index < RepecwpHanami::Action
        def handle(_request, response)
          response[:series_list] = RepecwpHanami::Repos::SeriesRepo.new.all
        end
      end
    end
  end
end
