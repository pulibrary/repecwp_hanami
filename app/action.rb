# auto_register: false
# frozen_string_literal: true

require "hanami/action"
require "dry/monads"

# The Repecwp Hanami application -- a Hanami 3 port of the Rails `repecwp`
# app's models (see claude_conversion.txt for the conversion notes).
module RepecwpHanami
  # Base class for every action under `app/actions/`.
  #
  # @abstract Subclass per controller/verb (e.g. `Actions::Papers::Show`)
  #   and define `#handle`.
  class Action < Hanami::Action
    # Provide `Success` and `Failure` for pattern matching on operation results
    include Dry::Monads[:result]

    before :set_current_user

    # Ports `ApplicationController#get_current_user!`: hands the
    # signed-in user (if any) to the view via the response's exposures,
    # exactly once per request -- never from the view/Context layer
    # itself (layer-mapping.md §4's "mistake to skip, not repeat").
    # `Warden::Proxy#user` already *is* the real struct here --
    # `config/app.rb`'s `serialize_from_session` deserializes the
    # session's stored uid back into one via this same `user_repo`, so
    # there's no second lookup to do.
    #
    # @api private
    def set_current_user(request, response)
      response[:current_user] = warden_session(request)&.user
    end

    # Ports `ApplicationController#authenticate_user!`. Rails applied
    # this to every action by default and opted specific actions out with
    # `skip_before_action`; here each action opts in explicitly with
    # `before :require_authentication` instead, since there's no
    # filter-inheritance magic to replicate (layer-mapping.md §3).
    #
    # @api private
    def require_authentication(_request, response)
      response.redirect_to "/" unless response[:current_user]
    end

    private

    # @api private
    def warden_session(request) = request.env["warden"]
  end
end
