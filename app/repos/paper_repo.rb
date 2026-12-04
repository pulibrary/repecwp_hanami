# frozen_string_literal: true

module RepecwpHanami
  module Repos
    class PaperRepo < RepecwpHanami::DB::Repo
      def all = paper_with_series.to_a
      def get(id) = paper_with_series.by_pk(id).one!

      def create(attributes)
        attributes[:created_at] = Time.now
        attributes[:updated_at] = Time.now
        papers.changeset(:create, attributes).commit
      end

      def update(id, attributes)
        attributes[:updated_at] = Time.now
        papers.by_pk(id).changeset(:update, attributes).commit
        get(id)
      end

      def delete(id) = papers.by_pk(id).delete

      def paper_with_series = papers.combine(:series)
    end
  end
end
