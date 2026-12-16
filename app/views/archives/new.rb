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

        # @return [String] the form's `action` attribute
        expose :form_action do |archive|
          archive&.id ? "/archives/#{archive.id}" : "/archives"
        end

        # @return [String] submit-button label
        expose :submit_label do |archive|
          "#{archive&.id ? "Update" : "Create"} Archive"
        end

        # @return [String] the method-override hidden field's value
        expose :http_method do |archive|
          archive&.id ? "patch" : "post"
        end
      end
    end
  end
end
