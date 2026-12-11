# auto_register: false
# frozen_string_literal: true

require "rack/protection/authenticity_token"

module RepecwpHanami
  module Views
    # Ported from the Rails app's app/helpers/application_helper.rb (mixed
    # into every view there via Rails' automatic helper inclusion). Included
    # into Context below so templates can call these the same way the Rails
    # ones did (`format_authors(paper)`, etc.) - `format_file_url` isn't
    # ported here since it's already a method on
    # {RepecwpHanami::Structs::Paper} itself, and `script_name` (a Rails
    # asset-pipeline-prefix helper) has no Hanami equivalent to port.
    #
    # Both methods below read a paper's/archive's already-combined `series`
    # association (via PaperRepo#get's `.combine(:series)`) rather than
    # re-querying Series themselves, unlike the Rails originals - views
    # shouldn't reach into a repo directly.
    module Helpers
      # @param paper [RepecwpHanami::Structs::Paper]
      # @return [Array<Hash>] one entry per non-blank author1..5, each with
      #   :name, :fname, :lname, :workplace
      def format_authors(paper)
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

      # @param paper [RepecwpHanami::Structs::Paper]
      # @return [String, nil] "<series handle>:<paper number>", or nil with
      #   no combined series
      def format_handle(paper)
        return if paper.series.nil?

        "#{paper.series.handle}:#{paper.papernumber}"
      end

      # @param series [RepecwpHanami::Structs::Series, nil]
      # @return [Hanami::View::HTML::SafeString] an HTML link to the series,
      #   or an empty one with no series - `raw` marks it HTML-safe so `<%=`
      #   doesn't escape the tag itself
      def series_link(series)
        return raw("") if series.nil?

        raw(%(<a class="button" href="/series/#{series.id}">Go to #{series.sectionurlid}</a>))
      end

      # Ported from the Rails layout's `csrf_meta_tags`, rendered once per
      # page (see app/templates/layouts/app.html.erb). The "Login" link
      # (`data-method: post`, app/templates/pul_assets/_menu.html.erb) is
      # resubmitted as a real POST by the click handler in
      # app/assets/js/app.js, which attaches this token the same way
      # rails-ujs attaches Rails' own - OmniAuth's request phase
      # (`OmniAuth::AuthenticityTokenProtection`) rejects every submission
      # without it.
      #
      # Deliberately *not* Hanami's own CSRF token: it's a plain hex
      # string, while `Rack::Protection::AuthenticityToken` (what
      # OmniAuth's check is built on) expects masked base64 bytes in the
      # session - a format mismatch, not just a different key, that makes
      # every submitted token fail validation. This calls the same
      # `Rack::Protection::AuthenticityToken.token` that check itself uses,
      # so it manages its own correctly-formatted session value instead.
      #
      # `path: nil` (the default) builds one global, page-wide token good
      # for any path/verb on this session - same shape as what Rails embeds
      # once per page - rather than a token baked into one link's href.
      #
      # @param session [Hanami::Action::Request::Session]
      # @return [String]
      def omniauth_authenticity_token(path = nil, verb: :post, session: self.session)
        Rack::Protection::AuthenticityToken.token(session, path: path, method: verb)
      end
    end
  end
end
