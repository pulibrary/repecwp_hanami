# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from archives#edit (relies on the same `set_archive`
      # before_action as #show) - see Archives::Show's comment on `id:`.
      class Edit < RepecwpHanami::View
        expose :archive do |id:|
          RepecwpHanami::Repos::ArchiveRepo.new.get(id.to_i)
        end
      end
    end
  end
end
