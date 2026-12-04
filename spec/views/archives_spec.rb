# frozen_string_literal: true

RSpec.describe "RepecwpHanami::Views::Archives", :db do
  let(:context) { fake_view_context }
  let(:admin) { RepecwpHanami::Repos::UserRepo.new.get(Factory[:user, role: "admin"].id) }

  describe RepecwpHanami::Views::Archives::Index do
    it "lists every archive, with no admin-only links for a guest" do
      archive = Factory[:archive, name: "Princeton Economics", handle: "RePEc:pu"]

      html = described_class.new.call(context: context).to_s

      expect(html).to include(archive.name, archive.handle)
      expect(html).not_to include("Add New Archive")
    end

    it "shows the add-archive link to an admin" do
      html = described_class.new.call(context: context, current_user: admin).to_s

      expect(html).to include("Add New Archive")
    end
  end

  describe RepecwpHanami::Views::Archives::Show do
    it "shows every one of an archive's fields, with no edit link for a guest" do
      archive = Factory[:archive, name: "Princeton Economics", handle: "RePEc:pu", maintainer_email: "econ@princeton.edu"]

      html = described_class.new.call(context: context, id: archive.id).to_s

      expect(html).to include(archive.name, archive.handle, archive.maintainer_email)
      expect(html).not_to include(">Edit<")
    end

    it "shows the edit link to an admin" do
      archive = Factory[:archive]

      html = described_class.new.call(context: context, id: archive.id, current_user: admin).to_s

      expect(html).to include(">Edit<")
    end
  end

  describe RepecwpHanami::Views::Archives::New do
    it "renders a blank create form" do
      html = described_class.new.call(context: context).to_s

      expect(html).to include("Create Archive")
    end
  end

  describe RepecwpHanami::Views::Archives::Edit do
    it "loads the archive but hides the form from a non-admin" do
      archive = Factory[:archive, name: "Princeton Economics"]

      html = described_class.new.call(context: context, id: archive.id).to_s

      expect(html).to include("Editing Archive")
      expect(html).not_to include("Update Archive")
    end

    it "shows the populated form to an admin" do
      archive = Factory[:archive, name: "Princeton Economics"]

      html = described_class.new.call(context: context, id: archive.id, current_user: admin).to_s

      expect(html).to include("Update Archive", archive.name)
    end
  end
end
