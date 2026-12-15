# Ported from the Rails app's app/views/papers/show.json.jbuilder. The
# `paper` local replaces the `@paper` ivar. Same explicit `iso8601`
# timestamps as archives_show.json.jbuilder (see its comment). Same
# incomplete field list as papers_index.json.jbuilder (see its comment) -
# this one genuinely has no self-link in the Rails source, unlike index.
json.extract! paper, :id, :title, :author1first, :author1mid, :author1last, :author1workplace, :author2first, :author2mid, :author2last, :author2workplace, :author3first, :author3mid, :author3last, :author3workplace, :author4first, :author4mid, :author4last, :author4workplace, :author5first, :author5mid, :author5last, :author5workplace, :abstract, :creationdate, :sectionurlid, :papernumber, :filefunction, :jel, :keywords, :suppress
json.created_at paper.created_at&.iso8601
json.updated_at paper.updated_at&.iso8601
