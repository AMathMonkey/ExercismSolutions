local EliudsEggs = {}

function EliudsEggs.egg_count(number)
  local result = 0
  while number > 0 do
    if number & 1 == 1 then
      result = result + 1
    end
    number = number >> 1
  end
  return result
end

return EliudsEggs
