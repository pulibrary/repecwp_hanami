# Ported from the Rails app's app/views/papers/index.json.jbuilder, kept as
# a jbuilder template (see app/templates/archives/index.json.jbuilder's
# comment for why). `@papers` became the `papers` exposure;
# `paper_url(paper, format: :json)` became a literal path.
json.array!(papers) do |paper|
  json.extract! paper, :id, :title, :author1first, :author1mid, :author1last, :author1workplace, :author2first, :author2mid, :author2last, :author2workplace, :author3first, :author3mid, :author3last, :author3workplace, :author4first, :author4mid, :author4last, :author4workplace, :author5first, :author5mid, :author5last, :author5workplace, :abstract, :creationdate, :sectionurlid, :papernumber, :filefunction, :jel, :keywords, :suppress
  json.url "/papers/#{paper.id}.json"
end
