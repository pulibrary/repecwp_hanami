# frozen_string_literal: true

# Ported from the Rails app's lib/tasks/repec.rake. The original assigned
# `series_list = Series.all` but never used it - dropped here rather than
# ported as dead code. `:environment` (`require "hanami/prepare"`, boots the
# app) is Hanami's own equivalent of Rails' `:environment` task dependency -
# see lib/hanami/rake_tasks.rb.
namespace :repec do
  desc "Check all paper URLs"
  task url_check: :environment do
    RepecwpHanami::Repos::PaperRepo.new.all_with_series.each do |paper|
      response = paper.check_url
      sleep 2

      if response.nil?
        puts "#{paper.sectionurlid},#{paper.id},#{paper.format_file_url},No URL"
      else
        puts "#{paper.sectionurlid},#{paper.id},#{paper.format_file_url},#{response.status}"
      end
    end
  end
end
