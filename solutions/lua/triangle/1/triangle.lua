local function valid(a, b, c)
  return a > 0 and b > 0 and c > 0 and a + b >= c and b + c >= a and a + c >= b
end

return {
  kind = function(a, b, c)
    if not valid(a, b, c) then
      error("Input Error")
    end
    if a == b and b == c then
      return 'equilateral'
    end
    if a == b or b == c or a == c then
      return 'isosceles'
    end
    return 'scalene'
  end
}
