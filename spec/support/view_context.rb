# frozen_string_literal: true

require "rack/mock_request"
require "hanami/action/request"
require "hanami/action/params"

# A view rendered outside of a real Hanami::Action (as in spec/views, which
# render Views directly rather than through a full request/action cycle)
# has no request bound to its Context unless one is built by hand.
# Hanami::Helpers::FormHelper#form_for reads session/CSRF state off
# `_context.request` unconditionally, and the `app` layout's shared
# `_menu` partial calls `flash[:notice]` (-> `request.flash`), so any
# view spec needs a real request standing in for the one an Action
# supplies in production -- not a test double, since the gem calls real
# methods on it. `session_enabled: true` is required for `flash`/`session`
# to work at all (see Hanami::Action::Request#flash); Rack::Request#session
# lazily creates an empty `env["rack.session"]` Hash itself, so no real
# session middleware is needed just to exercise this.
def fake_view_context
  env = Rack::MockRequest.env_for("/")
  params = Hanami::Action::Params.new(env: env)
  request = Hanami::Action::Request.new(env: env, params: params, session_enabled: true)
  RepecwpHanami::Views::Context.new(request: request, inflector: Hanami.app["inflector"])
end
