# Ported from the Rails app's app/views/papers/index.json.jbuilder,
# unchanged apart from the `papers`/`paper` locals (were `@papers`/the
# block-local) and the self-link being a plain relative path (see
# archives_index.json.jbuilder's comment on why). Fixes one real gap from
# this app's first JSON port: that port rebuilt this endpoint as a plain
# `Hash#slice`/`#to_json` in the action instead of using this template, and
# dropped the `json.url` self-link line entirely in the process - this
# restores it. (The field list itself was always correct: it omits
# `wpid`/`url`/`series_id` even though all three are real columns, since
# that's the actual, incomplete field list Rails' own template extracts.)
json.array!(papers) do |paper|
  json.extract! paper, :id, :title, :author1first, :author1mid, :author1last, :author1workplace, :author2first, :author2mid, :author2last, :author2workplace, :author3first, :author3mid, :author3last, :author3workplace, :author4first, :author4mid, :author4last, :author4workplace, :author5first, :author5mid, :author5last, :author5workplace, :abstract, :creationdate, :sectionurlid, :papernumber, :filefunction, :jel, :keywords, :suppress
  json.url "/papers/#{paper.id}.json"
end
