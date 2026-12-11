# frozen_string_literal: true

# Stand-ins for the Rails route helpers (`archives_path`, `archive_path`,
# etc) the ported spec/system specs call - Hanami generates no such
# helpers, so these are just the literal paths config/routes.rb defines,
# named the same way Rails would have.
module RouteHelpers
  def root_path = "/"

  def archives_path = "/archives"
  def archive_path(archive) = "/archives/#{archive.id}"
  def new_archive_path = "/archives/new"
  def edit_archive_path(archive) = "/archives/#{archive.id}/edit"

  def series_index_path = "/series"
  def series_path(series) = "/series/#{series.id}"
  def new_series_path = "/series/new"
  def edit_series_path(series) = "/series/#{series.id}/edit"

  def papers_path = "/papers"
  def paper_path(paper) = "/papers/#{paper.id}"
  def new_paper_path = "/papers/new"
  def edit_paper_path(paper) = "/papers/#{paper.id}/edit"
end

RSpec.configure do |config|
  config.include RouteHelpers, type: :feature
end
