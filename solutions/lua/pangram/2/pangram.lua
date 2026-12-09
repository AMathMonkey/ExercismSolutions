return function(s)
  local letters = {}
  local n = 0
  for c in s:lower():gmatch("%a") do
    if not letters[c] then n = n + 1 end
    letters[c] = true
  end
  return n == 26
end
