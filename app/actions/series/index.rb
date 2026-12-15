# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Public. Also wired as the app's root action - see config/routes.rb.
      # Loads no data itself - RepecwpHanami::Views::Series::Index does
      # that.
      class Index < RepecwpHanami::Action
      end
    end
  end
end
