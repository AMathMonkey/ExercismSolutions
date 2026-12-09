return {
  transform = function(dataset)
    local res = {}
    for score, letters in pairs(dataset) do
      for _, letter in ipairs(letters) do
        res[letter:lower()] = score
      end
    end
    return res
  end
}
