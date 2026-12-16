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

        # @return [String] the form's `action` attribute
        expose :form_action do |series|
          series&.id ? "/series/#{series.id}" : "/series"
        end

        # @return [String] submit-button label
        expose :submit_label do |series|
          "#{series&.id ? "Update" : "Create"} Series"
        end

        # @return [String] the method-override hidden field's value
        expose :http_method do |series|
          series&.id ? "patch" : "post"
        end
      end
    end
  end
end
