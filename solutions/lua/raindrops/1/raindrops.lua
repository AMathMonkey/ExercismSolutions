local mappings = {
  {3, "Pling"},
  {5, "Plang"},
  {7, "Plong"},
}

return function(n)
  local result = ""
  for _, m in ipairs(mappings) do
    local m, s = table.unpack(m)
    if n % m == 0 then result = result .. s end
  end
  return result == "" and tostring(n) or result
end
