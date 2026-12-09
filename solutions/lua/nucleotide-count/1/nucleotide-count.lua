local DNA = {}

DNA.__index = DNA

function DNA:new(strand)
  local counts = { A = 0, T = 0, G = 0, C = 0 }
  for c in strand:gmatch(".") do
    local prev = counts[c]
    if not prev then
      error("Invalid Sequence")
    end
    counts[c] = prev + 1
  end
  return setmetatable({nucleotideCounts = counts}, self)
end

function DNA:count(letter)
  local result = self.nucleotideCounts[letter]
  if not result then
    error("Invalid Nucleotide")
  end
  return result
end

return DNA
