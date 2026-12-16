# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Series
      # See Archives::Show's comment on `id:`.
      class Edit < RepecwpHanami::View
        expose :series do |id:|
          RepecwpHanami::Repos::SeriesRepo.new.get(id.to_i)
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
