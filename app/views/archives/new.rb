# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # There's no concept of a blank, unsaved model instance yet (structs
      # only come from a repo query - see spec/structs/paper_spec.rb's
      # comment), so this defaults to `nil`; app/templates/archives/_form.html.erb
      # treats a nil `archive` as "new".
      class New < RepecwpHanami::View
        expose :archive do
          nil
        end
      end
    end
  end
end
