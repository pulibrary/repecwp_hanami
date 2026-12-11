# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Papers
      # Ported from papers#show (public).
      class Show < RepecwpHanami::Action
        def handle(request, response)
          response[:paper] = RepecwpHanami::Repos::PaperRepo.new.get(request.params[:id].to_i)
        end
      end
    end
  end
end
