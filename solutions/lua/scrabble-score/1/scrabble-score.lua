local MAPPING = {}
for c in string.gmatch("AEIOULNRST", ".") do
  MAPPING[c] = 1
end
MAPPING["D"] = 2
MAPPING["G"] = 2
for c in string.gmatch("BCMP", ".") do
  MAPPING[c] = 3
end
for c in string.gmatch("FHVWY", ".") do
  MAPPING[c] = 4
end
MAPPING["K"] = 5
MAPPING["J"] = 8
MAPPING["X"] = 8
MAPPING["Q"] = 10
MAPPING["Z"] = 10

return { 
  score = function(word)
    word = word or ""
    local res = 0
    for c in word:upper():gmatch(".") do
      res = res + MAPPING[c]
    end
    return res
  end
}
