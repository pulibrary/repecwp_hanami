# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Archives
      # Ported from `archives/new.html.erb`. Rails rendered this against
      # `Archive.new` -- an unsaved, all-`nil` instance. A repo-backed
      # struct can't represent that (it's immutable and only ever comes
      # from a real row), so the exposed `archive` is a plain stand-in
      # with the same reader interface the `_form` partial needs, per
      # layer-mapping.md §7.
      class New < RepecwpHanami::View
        BlankArchive = Struct.new(:id, :handle, :name, :maintainer_email, :description, :url)
        private_constant :BlankArchive

        expose(:archive) { BlankArchive.new }
      end
    end
  end
end
