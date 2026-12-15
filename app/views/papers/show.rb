# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # See Archives::Show's comment on `id:`. `PaperRepo#get` combines the
      # paper's `series` association - the template's admin-only "Go to
      # series" link relies on it.
      class Show < RepecwpHanami::View
        expose :paper do |id:|
          RepecwpHanami::Repos::PaperRepo.new.get(id.to_i)
        end

        # @param paper [RepecwpHanami::Structs::Paper]
        # @return [Array<Hash>] one entry per non-blank author1..5, each
        #   with :name, :fname, :lname, :workplace
        expose :authors do |paper|
          (1..5).filter_map do |n|
            first = paper.public_send(:"author#{n}first")
            next if first.nil? || first.empty?

            names = [first, paper.public_send(:"author#{n}mid"), paper.public_send(:"author#{n}last")]
            names.delete("NULL")

            {
              name: names.join(" "),
              fname: first,
              lname: paper.public_send(:"author#{n}last"),
              workplace: paper.public_send(:"author#{n}workplace")
            }
          end
        end
      end
    end
  end
end
