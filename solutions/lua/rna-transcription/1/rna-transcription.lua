local mappings = {
  G = "C",
  C = "G",
  T = "A",
  A = "U",
}

return function(dna)
  local result = {}
  for c in dna:gmatch(".") do
    table.insert(result, mappings[c]) 
  end
  return table.concat(result)
end
