# frozen_string_literal: true

# `:environment` (`require "hanami/prepare"`, boots the app) - see
# lib/hanami/rake_tasks.rb.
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
