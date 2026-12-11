# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from papers#show, via the `set_paper` before_action - see
      # Archives::Show's comment on `id:`. `PaperRepo#get` combines the
      # paper's `series` association - app/views/helpers.rb's
      # series_link/format_handle rely on it.
      class Show < RepecwpHanami::View
        expose :paper do |id:|
          RepecwpHanami::Repos::PaperRepo.new.get(id.to_i)
        end
      end
    end
  end
end
