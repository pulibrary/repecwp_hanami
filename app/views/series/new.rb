# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # There's no equivalent of a blank, unsaved instance here (structs only
      # come from a repo query - see spec/structs/paper_spec.rb's comment),
      # so this defaults to `nil`; app/templates/series/_form.html.erb
      # treats a nil `series` as "new".
      class New < RepecwpHanami::View
        expose :series do
          nil
        end
      end
    end
  end
end
