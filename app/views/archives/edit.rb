# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # See Archives::Show's comment on `id:`.
      class Edit < RepecwpHanami::View
        expose :archive do |id:|
          RepecwpHanami::Repos::ArchiveRepo.new.get(id.to_i)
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
