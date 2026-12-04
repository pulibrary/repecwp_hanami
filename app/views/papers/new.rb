# frozen_string_literal: true

module RepecwpHanami
  module Views
    module Papers
      # Ported from `papers/new.html.erb`. See
      # {RepecwpHanami::Views::Archives::New} for the blank-stand-in
      # rationale. Fields match `paper_params` exactly (title, all five
      # authors' first/mid/last/workplace, abstract, creationdate,
      # sectionurlid, papernumber, url, filefunction, jel, keywords,
      # suppress, wpid, series_id).
      class New < RepecwpHanami::View
        include Deps["repos.series_repo"]

        BlankPaper = Struct.new(
          :id, :title,
          :author1first, :author1mid, :author1last, :author1workplace,
          :author2first, :author2mid, :author2last, :author2workplace,
          :author3first, :author3mid, :author3last, :author3workplace,
          :author4first, :author4mid, :author4last, :author4workplace,
          :author5first, :author5mid, :author5last, :author5workplace,
          :abstract, :creationdate, :sectionurlid, :papernumber, :url,
          :filefunction, :jel, :keywords, :suppress, :wpid, :series_id
        )
        private_constant :BlankPaper

        expose(:paper) { BlankPaper.new }

        # @return [Array<RepecwpHanami::Structs::Series>] options for the
        #   `series_id` select, labeled by `sectionurlid`
        expose(:all_series) { series_repo.all }
      end
    end
  end
end
