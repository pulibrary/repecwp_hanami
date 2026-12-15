# auto_register: false
# frozen_string_literal: true

require "rack/protection/authenticity_token"

module RepecwpHanami
  module Views
    class Context < Hanami::View::Context
      # `request`/`response` come from `RepecwpHanami::Action#view_context_options`
      # - `request` is supplied by the framework itself for every
      # app-integrated action; `response` is added there explicitly so
      # `#flash` below has something to read.
      #
      # This class comes *before* the framework's own
      # `Context::ClassExtension::InstanceMethods#initialize` in the
      # ancestor chain (a module prepended to a superclass still resolves
      # after an un-prepended subclass's own methods), so this runs first on
      # every `Context.new` call - including `inflector:`/`routes:`/
      # `assets:`/`i18n:`, which that later `initialize` needs to set up
      # `#assets`/`#routes`/etc. They have to be re-forwarded through `super`
      # here rather than dropped, or every template's `favicon_tag` and
      # friends break with "Assets not available".
      attr_reader :request, :response

      def initialize(request: nil, response: nil, **rest)
        @request = request
        @response = response
        super(request: request, **rest)
      end

      # Used by every template's `current_user&.admin?` checks.
      # `dup_for_rendering` (used for each partial/nested render)
      # shallow-copies this memoized value along with the rest of the
      # context, so this only queries once per request even though
      # partials each get their own Context instance.
      #
      # Reads `request.env["warden"].user` - see
      # `RepecwpHanami::Action#current_user`'s comment (same lookup,
      # duplicated here since a view `Context` can't call that private
      # action method directly).
      #
      # @return [RepecwpHanami::Structs::User, nil]
      def current_user
        return @current_user if defined?(@current_user)

        omniauth_hash = request&.env&.[]("warden")&.user
        @current_user = omniauth_hash ? RepecwpHanami::Repos::UserRepo.new.from_omniauth(omniauth_hash) : nil
      end

      # Every admin-only-UI check in a template used to read `current_user&.
      # admin?` directly - pulled out here so that decision (what counts as
      # "admin") lives in one place rather than being re-spelled at each call
      # site.
      #
      # @return [Boolean]
      def admin?
        !!current_user&.admin?
      end

      # @return [Hanami::Action::Flash, Hash] the current request's flash
      def flash
        response&.flash || {}
      end

      # Used by {#omniauth_authenticity_token} below.
      #
      # @return [Hanami::Action::Request::Session, nil]
      def session
        request&.session
      end

      # Rendered once per page (see app/templates/layouts/app.html.erb). The
      # "Login" link (`data-method: post`,
      # app/templates/pul_assets/_menu.html.erb) is resubmitted as a real
      # POST by the click handler in app/assets/js/csrf.js, which attaches
      # this token - OmniAuth's request phase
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
      # for any path/verb on this session, rather than a token baked into
      # one link's href.
      #
      # @return [String]
      def omniauth_authenticity_token(path = nil, verb: :post)
        Rack::Protection::AuthenticityToken.token(session, path: path, method: verb)
      end
    end
  end
end
