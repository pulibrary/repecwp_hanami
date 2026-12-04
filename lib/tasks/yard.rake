# frozen_string_literal: true

begin
  require "yard"

  YARD::Rake::YardocTask.new(:doc)
rescue LoadError
  desc "Generate YARD documentation (unavailable: the yard gem isn't installed)"
  task :doc do
    warn "Add `gem \"yard\"` to the Gemfile to use this task."
  end
end
