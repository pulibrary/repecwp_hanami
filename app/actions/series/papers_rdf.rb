# frozen_string_literal: true

module RepecwpHanami
  module Actions
    module Series
      # Ported from `SeriesController#show`'s `format.rdf` branch
      # (`render rdf: @series`, rendering `series/show.rdf.erb`) as
      # reached via the Rails app's legacy per-series `pri_handle` route
      # hack (`get "#{ser.pri_handle}/#{ser.pri_handle}", to:
      # 'series#show', id: ser.id, format: true`) -- see config/routes.rb
      # for why this is a single dynamic `/:pri_handle/:pri_handle2.rdf`
      # route rather than one static route generated per series row.
      #
      # A dedicated action (not a format branch on `Actions::Series::Show`)
      # for the same reason as `Actions::Archives::Rdf`/`Actions::Series::Rdf`
      # (layer-mapping.md §6): this renders a different record's worth of
      # ReDIF-Paper entries (every paper in the series), which has no HTML
      # view to pair a format branch with -- `show.html.erb` renders the
      # series itself, not its papers' ReDIF fields.
      class PapersRdf < RepecwpHanami::Action
        include Deps["repos.series_repo"]
        include RepecwpHanami::Views::Helpers

        def handle(request, response)
          pri_handle = request.params[:pri_handle]
          halt 404 unless pri_handle == request.params[:pri_handle2]

          series = series_repo.find_with_papers_by_pri_handle(pri_handle)
          halt 404 if series.nil?

          response.headers["Content-Type"] = "text/plain"
          response.body = series.papers.map { |paper| render_paper(series, paper) }.join
        end

        private

        def render_paper(series, paper)
          lines = ["Template-Type: ReDIF-Paper 1.0"]

          format_authors(paper).each do |author|
            lines.concat([
              "Author-Name: #{author[:name]}",
              "Author-X-Name-First: #{author[:fname]}",
              "Author-X-Name-Last: #{author[:lname]}",
              "Author-Workplace-Name: #{author[:workplace]}"
            ])
          end

          lines << "Title: #{paper.title}"
          lines << "Abstract: #{paper.abstract}" unless blank?(paper.abstract)
          lines << "Creation-Date: #{paper.creationdate}"
          lines << "File-URL: #{paper.url}"
          lines << "File-Function: #{paper.filefunction}" unless blank?(paper.filefunction)
          lines << "Number: #{paper.wpid}"
          lines << "Classification-JEL: #{paper.jel}" unless blank?(paper.jel)
          lines << "Keywords: #{paper.keywords}" unless blank?(paper.keywords)
          lines << "Handle: #{series.handle}:#{paper.papernumber}"

          "#{lines.join("\n")}\n\n"
        end

        def blank?(str) = str.nil? || str.empty?
      end
    end
  end
end
