# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # See Archives::Show's comment on `id:`, and Papers::New's comment
      # re: series_options/all_series.
      class Edit < RepecwpHanami::View
        expose :paper do |id:|
          RepecwpHanami::Repos::PaperRepo.new.get(id.to_i)
        end

        expose :all_series, private: true do
          RepecwpHanami::Repos::SeriesRepo.new.all
        end

        expose :series_options do |all_series|
          all_series.to_a.map { |s| [s.sectionurlid, s.id] }
        end

        # @return [String] the form's `action` attribute
        expose :form_action do |paper|
          paper&.id ? "/papers/#{paper.id}" : "/papers"
        end

        # @return [String] submit-button label
        expose :submit_label do |paper|
          "#{paper&.id ? "Update" : "Create"} Paper"
        end

        # @return [String] the method-override hidden field's value
        expose :http_method do |paper|
          paper&.id ? "patch" : "post"
        end

        # Pulls the dynamic `paper&.public_send(:"author#{n}...")`
        # method-name lookup out of the template.
        #
        # @return [Array<Hash>] one entry per author slot 1..5, each with
        #   :n, :first, :mid, :last, :workplace
        expose :author_rows do |paper|
          (1..5).map do |n|
            {
              n: n,
              first: paper&.public_send(:"author#{n}first"),
              mid: paper&.public_send(:"author#{n}mid"),
              last: paper&.public_send(:"author#{n}last"),
              workplace: paper&.public_send(:"author#{n}workplace")
            }
          end
        end
      end
    end
  end
end
