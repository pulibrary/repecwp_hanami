# auto_register: false
# frozen_string_literal: true

module RepecwpHanami
  module Views
    class Context < Hanami::View::Context
      # Mirrors Rails' automatic ApplicationHelper inclusion into every view -
      # makes format_authors/format_handle/series_link (ported from
      # app/helpers/application_helper.rb) callable from every template.
      include Helpers

      # `current_user` and `flash` are referenced by the ported templates
      # (archives/papers/series index/show, pul_assets/_menu) but aren't
      # wired up yet - there's no auth or session/flash layer ported. Define
      # these once that work happens; until then, every template that calls
      # them will raise NoMethodError if actually rendered.
    end
  end
end
