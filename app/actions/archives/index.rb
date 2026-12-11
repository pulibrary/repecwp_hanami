# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#index (`@archives = Archive.all`, public -
      # `skip_before_action :authenticate_user!, only: [:show, :index]`).
      # Loads no data itself - RepecwpHanami::Views::Archives::Index does
      # that.
      class Index < RepecwpHanami::Action
      end
    end
  end
end
