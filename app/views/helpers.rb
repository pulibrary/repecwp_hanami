# frozen_string_literal: true

module RepecwpHanami
  module Views
    # Mixed into `Hanami::View::Scope` by naming convention (template
    # bare method calls resolve against it) and into {RepecwpHanami::View}
    # directly (see `app/view.rb`) so `expose` blocks can call the same
    # methods.
    #
    # Ported from the Rails `ApplicationHelper` (app/helpers/application_helper.rb
    # in the source app). Only {#format_authors} made the cut: `format_handle`
    # and `format_file_url` duplicated logic the `Paper`/`Series` structs
    # already cover (or are only used by the `*.rdf.erb`/`*.json.jbuilder`
    # templates this pass deliberately didn't port -- see the HTML-first
    # scoping note), and `series_link` did a `Series.find` lookup that
    # belongs in a View `expose` block, not a pure helper (layer-mapping.md
    # §7) -- it's inlined directly in `papers/show.html.erb` instead,
    # since a paper's `series` is already loaded via `PaperRepo#get`'s combine.
    module Helpers
      # Ports `ApplicationHelper#format_authors`: builds one hash per
      # non-blank author slot (Rails' `paper.send("author#{n}first")`
      # dynamic dispatch becomes `paper.public_send`, per layer-mapping.md
      # §7's guidance to keep this kind of loop out of the template itself).
      #
      # @param paper [RepecwpHanami::Structs::Paper]
      # @return [Array<Hash>] each with `:name`, `:fname`, `:lname`, `:workplace`
      def format_authors(paper)
        (1..5).each_with_object([]) do |n, authors|
          first = paper.public_send(:"author#{n}first")
          next if first.nil? || first.empty?

          last = paper.public_send(:"author#{n}last")
          authors << {
            name: format_name([first, paper.public_send(:"author#{n}mid"), last]),
            fname: first,
            lname: last,
            workplace: paper.public_send(:"author#{n}workplace")
          }
        end
      end

      private

      # Ports `ApplicationHelper#format_name` verbatim: RePEc import data
      # has historically stored a missing middle name as the literal
      # string `"NULL"` rather than a blank column (see
      # `ImportPapers#read_csv`'s CSV-quirk handling), so both that and a
      # real `nil` need filtering before the join.
      def format_name(names)
        names.compact.reject { |name| name == "NULL" }.join(" ")
      end
    end
  end
end
