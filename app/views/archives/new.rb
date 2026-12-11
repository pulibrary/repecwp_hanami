# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from archives#new (`@archive = Archive.new`). There's no
      # Hanami equivalent of a blank, unsaved AR instance yet (structs only
      # come from a repo query - see spec/structs/paper_spec.rb's comment),
      # so this defaults to `nil`; app/templates/archives/_form.html.erb
      # treats a nil `archive` as "new".
      class New < RepecwpHanami::View
        expose :archive do
          nil
        end
      end
    end
  end
end
