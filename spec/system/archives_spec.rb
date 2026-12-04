# frozen_string_literal: true

# Ported from spec/features/archives_spec.rb in the Rails app. Only the
# model layer (relations/repos/structs/migrations) has been built so far --
# there are no actions, views, templates, or routes yet (config/routes.rb is
# still empty) -- so every example here is `pending`: it runs for real
# against the live app, but is expected to fail until the corresponding
# Hanami layer exists (see references/sequencing-checklist.md in the
# rails-to-hanami skill for the suggested build order).
#
# Rails path helpers (archives_path, archive_path, etc.) don't exist without
# routes to generate them from, so literal path strings are used instead,
# matching Rails' RESTful `resources :archives`. FactoryBot's
# :princeton_admin/:valid_princeton_patron map to RepecwpHanami's own
# rom-factory `:user` factory with an explicit role.
RSpec.describe "Archives", :db, type: :feature do
  let(:archive) do
    RepecwpHanami::Repos::ArchiveRepo.new.create(
      name: "Princeton Economics",
      handle: "RePEc:pu",
      maintainer_email: "econ@princeton.edu",
      description: "The RePEc archive for Princeton's economics department.",
      url: "https://www.princeton.edu/repec/pu"
    )
  end

  describe "index" do
    it "lists every archive to a guest, with no admin-only links" do
      pending "no Actions::Archives::Index / Views::Archives::Index exist yet"

      archive
      visit "/archives"

      expect(page).to have_content("Princeton Economics")
      expect(page).to have_content("RePEc:pu")
      expect(page).not_to have_link("Add New Archive")
      expect(page).not_to have_link("Edit")
    end

    it "shows the add-archive link to a signed-in admin" do
      pending "no auth layer (Warden/OmniAuth) or Actions::Archives::Index exist yet"

      sign_in Factory[:user, role: "admin"]
      visit "/archives"

      expect(page).to have_link("Add New Archive")
    end

    it "does not show the add-archive link to a signed-in non-admin" do
      pending "no auth layer (Warden/OmniAuth) or Actions::Archives::Index exist yet"

      sign_in Factory[:user, role: "reader"]
      visit "/archives"

      expect(page).not_to have_link("Add New Archive")
    end
  end

  describe "show" do
    it "shows every one of an archive's fields to a guest, with no edit link" do
      pending "no Actions::Archives::Show / Views::Archives::Show exist yet"

      visit "/archives/#{archive.id}"

      expect(page).to have_content("RePEc:pu")
      expect(page).to have_content("Princeton Economics")
      expect(page).to have_content("econ@princeton.edu")
      expect(page).to have_content("The RePEc archive for Princeton's economics department.")
      expect(page).to have_content("https://www.princeton.edu/repec/pu")
      expect(page).not_to have_link("Edit")
    end

    it "shows the editlink to a signed-in admin" do
      pending "no auth layer (Warden/OmniAuth) or Actions::Archives::Show exist yet"

      sign_in Factory[:user, role: "admin"]
      visit "/archives/#{archive.id}"

      expect(page).to have_content("RePEc:pu")
      expect(page).to have_content("Princeton Economics")
      expect(page).to have_content("econ@princeton.edu")
      expect(page).to have_content("The RePEc archive for Princeton's economics department.")
      expect(page).to have_content("https://www.princeton.edu/repec/pu")
      expect(page).to have_link("Edit")
    end
  end

  describe "creating an archive" do
    it "redirects a guest to the homepage instead of the new-archive form" do
      pending "no Actions::Archives::New or root route exist yet"

      visit "/archives/new"

      expect(page).to have_current_path("/")
    end

    it "lets any signed-in user create an archive with every field filled in, not just an admin" do
      pending "no auth layer, Actions::Archives::New/Create, or views/forms exist yet"

      sign_in Factory[:user, role: "reader"]
      visit "/archives/new"

      fill_in "Handle", with: "RePEc:new"
      fill_in "Name", with: "New Archive"
      fill_in "Maintainer email", with: "new@example.org"
      fill_in "Description", with: "A brand new archive."
      fill_in "Url", with: "https://example.org/repec/new"
      click_button "Create Archive"

      expect(page).to have_content("Archive was successfully created")
      expect(page).to have_content("Handle RePEc:new")
      expect(page).to have_content("Name New Archive")
      expect(page).to have_content("Maintainer Email new@example.org")
      expect(page).to have_content("Description A brand new archive.")
      expect(page).to have_content("URL https://example.org/repec/new")
    end
  end

  describe "editing an archive" do
    it "renders a blank edit page for a signed-in non-admin -- the request isn't blocked, only the form" do
      pending "no auth layer or Actions::Archives::Edit exist yet"

      sign_in Factory[:user, role: "reader"]
      visit "/archives/#{archive.id}/edit"
      expect(page).to have_content("Editing Archive")
      expect(page).not_to have_field("Name")
      expect(page).not_to have_button("Update Archive")
    end

    it "lets an admin edit an archive" do
      pending "no auth layer or Actions::Archives::Edit/Update exist yet"

      sign_in Factory[:user, role: "admin"]
      visit "/archives/#{archive.id}/edit"
      expect(page).to have_content("Editing Archive")
      fill_in "Name", with: "Renamed Archive"
      click_button "Update Archive"

      expect(page).to have_content("Archive was successfully updated")
      expect(page).to have_content("Name Renamed Archive")
    end
  end
end
