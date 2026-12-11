# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#show (public - see Index's comment). Loads no
      # data itself - RepecwpHanami::Views::Archives::Show does that,
      # straight off the `id` route param.
      class Show < RepecwpHanami::Action
      end
    end
  end
end
