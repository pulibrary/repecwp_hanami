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
      # app/assets/js/csrf.js, which attaches this token the same way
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

      # The new-vs-edit form decisions below used to live directly in
      # archives/series/papers' `_form.html.erb` (an `if record&.id` /
      # ternary repeated three times, once per resource) - pulled out here
      # since it's the same decision for every resource, just the record and
      # collection path differ, and this is the layer every template already
      # reaches into for shared, non-exposure-specific presentation logic.

      # @param record [#id, nil] the archive/series/paper being edited, or
      #   nil/unsaved for a new one
      # @param collection_path [String] e.g. "/archives"
      # @return [String] the form's `action` attribute
      def form_action_path(record, collection_path)
        record&.id ? "#{collection_path}/#{record.id}" : collection_path
      end

      # @param record [#id, nil]
      # @return [Hanami::View::HTML::SafeString] the hidden `_method=patch`
      #   method-override field a persisted record's form needs (plain HTML
      #   forms have no PATCH verb), or nothing for a new record
      def method_override_field(record)
        return raw("") unless record&.id

        raw(%(<input type="hidden" name="_method" value="patch">))
      end

      # @param record [#id, nil]
      # @param noun [String] e.g. "Archive", "Series", "Paper"
      # @return [String] submit-button label
      def form_submit_label(record, noun)
        "#{record&.id ? "Update" : "Create"} #{noun}"
      end

      # @param value [Object] a checkbox-backed attribute, e.g. paper.suppress
      # @return [String, nil] "checked", or nil for an unchecked box
      def checked_attribute(value)
        "checked" if value
      end

      # Ported from app/templates/papers/_form.html.erb's `(1..5).each` loop
      # over `paper&.public_send(:"author#{n}...")` - the dynamic method
      # name lookup is exactly the kind of decision a template shouldn't make
      # itself.
      #
      # @param paper [RepecwpHanami::Structs::Paper, nil]
      # @return [Array<Hash>] one entry per author slot 1..5, each with :n,
      #   :first, :mid, :last, :workplace
      def author_field_rows(paper)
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

      # Ported from app/templates/papers/_form.html.erb's
      # `series_options.each do |sectionurlid, id| ... "selected" if
      # paper&.series_id == id ... end` - builds the whole `<option>` list in
      # one go rather than leaving the per-row "is this the selected one"
      # comparison in the template.
      #
      # @param series_options [Array<Array(String, Integer)>] the
      #   `series_options` exposure - [sectionurlid, id] pairs
      # @param selected_id [Integer, nil] the paper's current `series_id`
      # @return [Hanami::View::HTML::SafeString]
      def series_option_tags(series_options, selected_id)
        tags = series_options.map do |sectionurlid, id|
          selected = %( selected) if id == selected_id
          %(<option value="#{id}"#{selected}>#{sectionurlid}</option>)
        end

        raw(tags.join)
      end

      # Ported from app/templates/series/show.html.erb's `unless
      # series.provider_homepage.to_s.empty?` - wraps a URL field in a link,
      # or renders nothing when the field is blank.
      #
      # @param url [String, nil]
      # @return [Hanami::View::HTML::SafeString]
      def link_if_present(url)
        return raw("") if url.to_s.empty?

        raw(%(<a href="#{url}">#{url}</a>))
      end

      # Ported from app/templates/pul_assets/_menu.html.erb's `if
      # current_user ... else ... end` building one `lux-menu-bar` item -
      # kept here instead of split across the template's embedded JS-object
      # literal, which otherwise mixes Ruby branching into a string meant to
      # be read as a JS array.
      #
      # @return [Hanami::View::HTML::SafeString] one `{name: ..., href: ...,
      #   ...}` menu-item literal - `raw` keeps its single quotes from being
      #   HTML-escaped into `&#39;`, which would break the JS it's embedded in
      def auth_menu_item
        if current_user
          raw(%({name: 'Logout #{current_user.uid}', href: '/logout'},))
        else
          raw(%({name: 'Login', href: '/auth/entra_id', method: 'post'},))
        end
      end
    end
  end
end
