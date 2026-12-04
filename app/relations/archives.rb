# frozen_string_literal: true

module RepecwpHanami
  module Relations
    # The `archives` table: RePEc archive metadata (name, handle, url,
    # maintainer contact).
    #
    # Ported from the Rails `Archive < ActiveRecord::Base` model
    # (app/models/archive.rb in the source Rails app), which had no
    # associations or custom behavior.
    #
    # @see RepecwpHanami::Repos::ArchiveRepo
    # @see RepecwpHanami::Structs::Archive
    class Archives < RepecwpHanami::DB::Relation
      schema :archives, infer: true
    end
  end
end
