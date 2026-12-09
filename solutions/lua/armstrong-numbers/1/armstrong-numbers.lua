local ArmstrongNumbers = {}

function ArmstrongNumbers.is_armstrong_number(number)
  local s = tostring(number)
  local sum = 0
  for i = 1, #s do
    sum = sum + math.tointeger(s:sub(i, i)) ^ #s
  end
  return sum == number
end

return ArmstrongNumbers
