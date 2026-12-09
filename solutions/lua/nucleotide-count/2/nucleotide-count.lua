local DNA = {}

DNA.__index = DNA

function DNA:new(strand)
  local counts = { A = 0, T = 0, G = 0, C = 0 }
  for c in strand:gmatch(".") do
    counts[c] = (counts[c] or error("Invalid Sequence")) + 1
  end
  return setmetatable({nucleotideCounts = counts}, self)
end

function DNA:count(letter)
  return self.nucleotideCounts[letter] or error("Invalid Nucleotide")
end

return DNA
