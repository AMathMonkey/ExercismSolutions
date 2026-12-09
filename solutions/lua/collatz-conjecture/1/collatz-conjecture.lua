return function(n)
  assert(n > 0, "Only positive numbers are allowed")
  local result = 0
  while n > 1 do
    n = (n % 2 == 0) and (n / 2) or (3 * n + 1)
    result = result + 1
  end
  return result
end
