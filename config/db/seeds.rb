# This seeds file should create the database records required to run the app.
#
# The code should be idempotent so that it can be executed at any time.
#
# To load the seeds, run `hanami db seed`. Seeds are also loaded as part of `hanami db prepare`.

# Ported from the Rails app's db/seeds.rb: loads the real RePEc dataset
# (archives/series/papers) from the CSV files it shipped with - copied
# unchanged into config/db/seeds/ - then backfills each paper's download
# `url` from its series' `base_url`
# (see RepecwpHanami::Structs::Paper#format_file_url).
#
# Two deliberate differences from the Rails original:
#
# - Guarded by `archive_repo.all.any?` and skipped entirely if seeds were
#   already loaded. The Rails version wasn't idempotent (re-running it would
#   duplicate every row), but this file's own header comment above asks for
#   that, since `hanami db prepare` loads seeds every time it runs.
#
# - The URL backfill happens inline, right after each paper is created,
#   instead of as a second pass over every paper afterward
#   (`Paper.find_each do |paper| ... end` in the Rails original). `create`
#   already returns the paper with its series combined (what
#   `format_file_url` needs), and a paper's URL only ever depends on its own
#   series and papernumber, never on any other paper, so folding the two
#   passes into one changes nothing observable while skipping ~1,449 extra
#   per-paper lookups just to re-fetch what `create` already handed back.
require "csv"

archive_repo = RepecwpHanami::Repos::ArchiveRepo.new
series_repo = RepecwpHanami::Repos::SeriesRepo.new
paper_repo = RepecwpHanami::Repos::PaperRepo.new

if archive_repo.all.any?
  puts "Seeds already loaded (archives table is non-empty) - skipping."
else
  seeds_dir = File.join(__dir__, "seeds")

  CSV.foreach(File.join(seeds_dir, "archives_seeds.csv"), headers: true) do |row|
    archive_repo.create(row.to_hash.transform_keys(&:to_sym))
  end

  CSV.foreach(File.join(seeds_dir, "series_seeds.csv"), headers: true) do |row|
    series_repo.create(row.to_hash.transform_keys(&:to_sym))
  end

  # Papers are keyed to a series by matching sectionurlids, not by a
  # series_id column in the CSV - same lookup the Rails seeds.rb built via
  # `Series.all.to_h { |s| [s.sectionurlid, s.id] }`. A paper whose
  # sectionurlid matches no series (true of the real dataset's "RPPE" rows -
  # a pre-existing data quirk, not a conversion bug) gets series_id: nil,
  # same as the original.
  series_ids_by_sectionurlid = series_repo.all.to_h { |s| [s.sectionurlid, s.id] }

  CSV.foreach(File.join(seeds_dir, "paper_seeds_w_blanks.csv"), headers: true, skip_blanks: true) do |row|
    attributes = row.to_hash.transform_keys(&:to_sym)
    attributes[:series_id] = series_ids_by_sectionurlid[attributes[:sectionurlid]]

    paper = paper_repo.create(attributes)
    next if paper.papernumber.nil?

    url = paper.format_file_url
    next if url.nil?

    paper_repo.update(paper.id, url: url)
  end

  puts "Seeded #{archive_repo.all.size} archive(s), #{series_repo.all.size} series, " \
       "#{paper_repo.all.size} papers."
end
