function reduce(digits, start, span)
  local mul = 1
  for i = start, start + span - 1 do
    mul = mul * digits[i]
  end
  return mul
end

return function(config)
  local digitStr = config.digits
  local span = config.span
  local digits = {}
  for c in digitStr:gmatch("%d") do
    table.insert(digits, math.tointeger(c))
  end
  if #digits ~= #digitStr then
    error("Non-digit in input")
  end
  if span < 0 then
    error("Negative span")
  end
  if span > #digits then
    error("Span larger than input")
  end
  local max = 0
  for start = 1, #digits - span + 1 do
    max = math.max(max, reduce(digits, start, span))
  end
  return max
end
