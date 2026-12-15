# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Requires login, unlike archives/series' index actions. Loads no
      # data itself - RepecwpHanami::Views::Papers::Index does that.
      class Index < RepecwpHanami::Action
        before :require_login!
      end
    end
  end
end
