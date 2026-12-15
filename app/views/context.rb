# auto_register: false
# frozen_string_literal: true

module RepecwpHanami
  module Views
    class Context < Hanami::View::Context
      # Mirrors Rails' automatic ApplicationHelper inclusion into every view -
      # makes format_authors/format_handle/series_link (ported from
      # app/helpers/application_helper.rb) callable from every template.
      include Helpers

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

      # Ported from `ApplicationController#get_current_user!`
      # (`User.from_omniauth(session[:omniauth])`), used by every template's
      # `current_user&.admin?` checks. `dup_for_rendering` (used for each
      # partial/nested render) shallow-copies this memoized value along with
      # the rest of the context, so this only queries once per request even
      # though partials each get their own Context instance.
      #
      # `request.session[:omniauth]` became `request.env["warden"].user`
      # once login/logout moved to Warden - see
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

      # Used by {Helpers#omniauth_authenticity_token}'s default argument.
      #
      # @return [Hanami::Action::Request::Session, nil]
      def session
        request&.session
      end
    end
  end
end
