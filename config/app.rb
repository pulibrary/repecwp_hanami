# frozen_string_literal: true

require "hanami"

module RepecwpHanami
  class App < Hanami::App
    # app/assets/ now exists (hanami-assets, added to the Gemfile),
    # which auto-registers Hanami's own assets provider -- superseding
    # the plain Rack::Static mount this app used before hanami-assets
    # existed (layer-mapping.md §14 vs. §18). No manual middleware is
    # needed to serve compiled assets.
  end
end
