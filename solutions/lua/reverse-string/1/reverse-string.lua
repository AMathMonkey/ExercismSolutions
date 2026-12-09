return function(s)
  local res = {}
  for i = #s, 1, -1 do
    table.insert(res, s:sub(i, i))
  end
  return table.concat(res)
end
