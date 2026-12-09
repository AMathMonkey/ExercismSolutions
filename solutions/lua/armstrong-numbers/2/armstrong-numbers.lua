local ArmstrongNumbers = {}

function ArmstrongNumbers.is_armstrong_number(number)
  local s = tostring(number)
  local sum = 0
  for d in s:gmatch(".") do
    sum = sum + math.tointeger(d) ^ #s
  end
  return sum == number
end

return ArmstrongNumbers
