vowels = {a = true, e = true, i = true, o = true, u = true}
vowelsAndY = {y = true}
initialVowelSounds = {xr = true, yt = true}
for v, t in pairs(vowels) do
  vowelsAndY[v] = t
  initialVowelSounds[v] = t
end

function translateWord(word)
  for v in pairs(initialVowelSounds) do
    if word:find("^" .. v) then
      return word .. "ay"
    end
  end
  local initConsonants = ""
  for i = 1, #word do
    local c = word:sub(i, i)
    if vowelsAndY[c] then
      break
    else
      initConsonants = initConsonants .. c
    end
  end
  local restOfWord = word:sub(#initConsonants + 1)
  if restOfWord:find("^u") and initConsonants:find("q$") then
    return restOfWord:sub(2) .. initConsonants:sub(1, #initConsonants - 1) .. "quay"
  elseif #initConsonants == 0 and restOfWord:find("^y") then
    return restOfWord:sub(2) .. "yay"
  else
    return restOfWord .. initConsonants .. "ay"
  end
end

return function(phrase)
  local result = {}
  for w in phrase:gmatch("%g+") do
    table.insert(result, translateWord(w))
  end
  return table.concat(result, " ")
end
