function reduce(digits, start, span)
  local mul = 1
  for i = start, start + span - 1 do
    mul = mul * digits:sub(i, i)
  end
  return mul
end

return function(config)
  local digits = config.digits
  local span = config.span
  if digits:find("%D") then error("Non-digit in input") end
  if span < 0 then error("Negative span") end
  if span > #digits then error("Span larger than input") end
  local max = 0
  for start = 1, #digits - span + 1 do
    max = math.max(max, reduce(digits, start, span))
  end
  return max
end
