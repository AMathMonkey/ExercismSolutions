return {
  valid = function(s)
    local even = false
    local digits = 0
    local sum = 0
    for i = #s, 1, -1 do
      local c = s:sub(i, i)
      local d = math.tointeger(c)
      if d then
        if even then
          d = d * 2
          if d > 9 then
            d = d - 9
          end
        end
        sum = sum + d
        even = not even
        digits = digits + 1
      elseif c ~= ' ' then
        return false
      end
    end
    return digits > 1 and sum % 10 == 0
  end
}
