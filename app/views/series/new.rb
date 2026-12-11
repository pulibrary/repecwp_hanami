# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # Ported from series#new (`@series = Series.new`). There's no Hanami
      # equivalent of a blank, unsaved AR instance (structs only come from a
      # repo query - see spec/structs/paper_spec.rb's comment), so this
      # defaults to `nil`; app/templates/series/_form.html.erb treats a nil
      # `series` as "new".
      class New < RepecwpHanami::View
        expose :series do
          nil
        end
      end
    end
  end
end
