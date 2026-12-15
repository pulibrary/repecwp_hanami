# frozen_string_literal: true

# Covers the attribute allowlist on archives/series/papers' create/update
# actions - ported from Rails' `archive_params`/`series_params`/
# `paper_params` (`params.require(...).permit(...)`), which the initial port
# dropped: every create/update action used to pass `request.params[...]`
# straight to its repo, so any real DB column not already protected by the
# repo itself (`id`, `created_at`, `updated_at`) was settable from the
# request, and `series_params` specifically excludes `pri_handle`/
# `base_url` (see Series::Create's comment on why) - neither had any test
# coverage before this file.
RSpec.describe "mass-assignment allowlist", type: :request, db: true do
  before do
    user = RepecwpHanami::Repos::UserRepo.new.create(provider: "entra_id", uid: "admin", role: "admin")
    get "/__test__/sign_in?provider=#{user.provider}&uid=#{user.uid}"
  end

  describe "POST /series" do
    it "does not let a client set pri_handle or base_url" do
      post "/series", series: {
        name: "Working Papers",
        handle: "wp",
        pri_handle: "evil",
        base_url: "https://evil.example/"
      }

      series = RepecwpHanami::Repos::SeriesRepo.new.all.find { |s| s.handle == "wp" }
      expect(series.pri_handle).to be_nil
      expect(series.base_url).to be_nil
    end
  end

  describe "PATCH /series/:id" do
    it "does not let a client overwrite pri_handle or base_url on an existing series" do
      series = RepecwpHanami::Repos::SeriesRepo.new.create(name: "Working Papers", pri_handle: "wp", base_url: "https://example.org/")

      patch "/series/#{series.id}", series: {name: "Renamed", pri_handle: "evil", base_url: "https://evil.example/"}

      updated = RepecwpHanami::Repos::SeriesRepo.new.get(series.id)
      expect(updated.name).to eq("Renamed")
      expect(updated.pri_handle).to eq("wp")
      expect(updated.base_url).to eq("https://example.org/")
    end
  end

  describe "POST /archives" do
    it "does not let a client pick the new record's id" do
      post "/archives", archive: {id: 999, handle: "h", name: "n"}

      archive = RepecwpHanami::Repos::ArchiveRepo.new.all.find { |a| a.handle == "h" }
      expect(archive.id).not_to eq(999)
    end
  end

  describe "POST /papers" do
    it "does not let a client pick the new record's id" do
      post "/papers", paper: {id: 999, title: "A Paper"}

      paper = RepecwpHanami::Repos::PaperRepo.new.all.find { |p| p.title == "A Paper" }
      expect(paper.id).not_to eq(999)
    end
  end
end
