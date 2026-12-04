# frozen_string_literal: true

RSpec.describe "RepecwpHanami::Views::Series", :db do
  let(:context) { fake_view_context }
  let(:admin) { RepecwpHanami::Repos::UserRepo.new.get(Factory[:user, role: "admin"].id) }

  describe RepecwpHanami::Views::Series::Index do
    it "lists every series with its paper count, with no admin-only link for a guest" do
      series = Factory[:series, name: "Working Papers", provider_institution: "Princeton University"]
      RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "Paper One")

      html = described_class.new.call(context: context).to_s

      expect(html).to include("Working Papers", "Princeton University", ">1<")
      expect(html).not_to include("Add New Series")
    end

    it "shows the add-series link to an admin" do
      html = described_class.new.call(context: context, current_user: admin).to_s

      expect(html).to include("Add New Series")
    end
  end

  describe RepecwpHanami::Views::Series::Show do
    it "shows a series' fields and attached papers, with no admin-only links for a guest" do
      series = Factory[:series, name: "Working Papers", provider_homepage: "https://economics.princeton.edu"]
      paper = RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "A Working Paper")

      html = described_class.new.call(context: context, id: series.id).to_s

      expect(html).to include("Working Papers", "https://economics.princeton.edu", "1 Attached Papers", paper.title)
      expect(html).not_to include("Edit Series", "Add New Paper")
    end

    it "shows admin-only edit/add-paper links to an admin" do
      series = Factory[:series]

      html = described_class.new.call(context: context, id: series.id, current_user: admin).to_s

      expect(html).to include("Edit Series", "Add New Paper")
    end
  end

  describe RepecwpHanami::Views::Series::New do
    it "renders a blank create form" do
      html = described_class.new.call(context: context).to_s

      expect(html).to include("Create Series")
    end
  end

  describe RepecwpHanami::Views::Series::Edit do
    it "loads the series but hides the form from a non-admin" do
      series = Factory[:series, name: "Working Papers"]

      html = described_class.new.call(context: context, id: series.id).to_s

      expect(html).to include("Editing Series")
      expect(html).not_to include("Update Series")
    end

    it "shows the populated form to an admin" do
      series = Factory[:series, name: "Working Papers"]

      html = described_class.new.call(context: context, id: series.id, current_user: admin).to_s

      expect(html).to include("Update Series", series.name)
    end
  end
end
