# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # See RepecwpHanami::Views::Archives::New's comment for why `paper`
      # defaults to nil. `series_options` reformats the private
      # `all_series` exposure below (every Series struct) into
      # [sectionurlid, id] option pairs. `all_series` is its own exposure,
      # not inlined into `series_options` directly, so Papers::Edit can
      # reuse the exact same `series_options` logic against its own
      # `all_series` - a sibling exposure is referenced as a plain
      # positional block parameter (`|all_series|`, not `|all_series:|`):
      # Hanami::View resolves those as exposure dependencies (computed
      # first, in the right order) rather than as input/param lookups.
      class New < RepecwpHanami::View
        expose :paper do
          nil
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
