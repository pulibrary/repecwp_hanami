# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from series#show (public).
      class Show < RepecwpHanami::Action
        def handle(request, response)
          response[:series] = RepecwpHanami::Repos::SeriesRepo.new.get(request.params[:id].to_i)
        end
      end
    end
  end
end
