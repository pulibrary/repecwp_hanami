ROM::SQL.migration do
  up   { add_column :papers, :url, String }
  down { drop_column :papers, :url }
end
