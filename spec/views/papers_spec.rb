# frozen_string_literal: true

RSpec.describe "RepecwpHanami::Views::Papers", :db do
  let(:context) { fake_view_context }
  let(:admin) { RepecwpHanami::Repos::UserRepo.new.get(Factory[:user, role: "admin"].id) }
  let(:series) { Factory[:series, sectionurlid: "wp"] }

  describe RepecwpHanami::Views::Papers::Index do
    it "lists every paper" do
      paper = RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "A Working Paper")

      html = described_class.new.call(context: context).to_s

      expect(html).to include(paper.title)
      expect(html).to include("Add New Paper", ">Edit<", ">Destroy<")
    end
  end

  describe RepecwpHanami::Views::Papers::Show do
    it "shows every one of a paper's fields, with its authors, and no edit link for a guest" do
      paper = RepecwpHanami::Repos::PaperRepo.new.create(
        series_id: series.id, title: "A Working Paper",
        author1first: "Jane", author1mid: "Q", author1last: "Doe", author1workplace: "Princeton University"
      )

      html = described_class.new.call(context: context, id: paper.id).to_s

      expect(html).to include(paper.title, "Jane", "Doe", "Princeton University")
      expect(html).not_to include(">Edit<")
    end

    it "shows the edit link to an admin" do
      paper = RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "A Working Paper")

      html = described_class.new.call(context: context, id: paper.id, current_user: admin).to_s

      expect(html).to include(">Edit<")
    end
  end

  describe RepecwpHanami::Views::Papers::New do
    it "renders a blank create form with a series select" do
      series # eager-load

      html = described_class.new.call(context: context).to_s

      expect(html).to include("Create Paper", "wp")
    end
  end

  describe RepecwpHanami::Views::Papers::Edit do
    it "loads the paper but hides the form from a non-admin" do
      paper = RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "A Working Paper")

      html = described_class.new.call(context: context, id: paper.id).to_s

      expect(html).to include("Editing Paper")
      expect(html).not_to include("Update Paper")
    end

    it "shows the populated form and a delete link to an admin" do
      paper = RepecwpHanami::Repos::PaperRepo.new.create(series_id: series.id, title: "A Working Paper")

      html = described_class.new.call(context: context, id: paper.id, current_user: admin).to_s

      expect(html).to include("Update Paper", paper.title, "Delete Paper")
    end
  end
end
