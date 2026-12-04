# frozen_string_literal: true

require "rom-factory"

Factory = ROM::Factory.configure do |config|
  config.rom = Hanami.app["db.rom"]
end

SPEC_ROOT.glob("factories/**/*.rb").each { |f| require f }
