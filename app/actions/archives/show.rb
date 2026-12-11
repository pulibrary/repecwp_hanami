# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Archives
      # Ported from archives#show (public - see Index's comment).
      class Show < RepecwpHanami::Action
        def handle(request, response)
          response[:archive] = RepecwpHanami::Repos::ArchiveRepo.new.get(request.params[:id].to_i)
        end
      end
    end
  end
end
