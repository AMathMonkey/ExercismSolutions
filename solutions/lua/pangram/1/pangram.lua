return function(s)
  local letters = {}
  for c in s:lower():gmatch("%a") do
    letters[c] = true
  end
  local n = 0
  for _ in pairs(letters) do n = n + 1 end
  return n == 26
end
