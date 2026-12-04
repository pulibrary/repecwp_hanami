# frozen_string_literal: true

require "rack/mock_request"
require "hanami/action/request"
require "hanami/action/params"

# A view rendered outside of a real Hanami::Action (as in spec/views, since
# there's no Actions layer yet -- see the rails-to-hanami skill's
# layer-mapping.md §13) has no request bound to its Context.
# Hanami::Helpers::FormHelper#form_for reads session/CSRF state off
# `_context.request` unconditionally, so any view spec rendering a form
# needs a real request standing in for the one an Action will eventually
# supply -- not a test double, since the gem calls real methods on it.
def fake_view_context
  env = Rack::MockRequest.env_for("/")
  params = Hanami::Action::Params.new(env: env)
  request = Hanami::Action::Request.new(env: env, params: params, session_enabled: false)
  RepecwpHanami::Views::Context.new(request: request, inflector: Hanami.app["inflector"])
end
