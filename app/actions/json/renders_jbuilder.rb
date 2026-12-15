# frozen_string_literal: true

require "jbuilder"

module RepecwpHanami
  module Actions
    module JSON
      # Shared by every action below: evaluates one of the jbuilder
      # templates in app/templates/json/ (ported, mostly unchanged, from
      # the Rails app's own `*.json.jbuilder` views - see each template's
      # own header comment for what, if anything, changed) against a plain
      # `Jbuilder` instance.
      #
      # This is the same thing ActionView's jbuilder template handler does
      # - bind a `json` local to a Jbuilder instance, expose the view's
      # other locals, and eval the template source against that binding -
      # just without pulling in actionview itself: none of these templates
      # use `json.partial!`, and that's the only thing `JbuilderTemplate`
      # (the real `Tilt`-registered engine jbuilder ships, see this app's
      # rails-to-hanami skill's §6) adds over the bare `Jbuilder` class.
      module RendersJbuilder
        TEMPLATES_DIR = Hanami.app.root.join("app", "templates", "json").freeze
        private_constant :TEMPLATES_DIR

        def render_jbuilder(template, locals = {})
          path = TEMPLATES_DIR.join(template)
          Jbuilder.new do |json|
            template_binding = binding
            locals.each { |name, value| template_binding.local_variable_set(name, value) }
            eval(path.read, template_binding, path.to_s) # rubocop:disable Security/Eval
          end.target!
        end
      end
    end
  end
end
