class Triangle

  def initialize(sides)
    @sides = sides
    a, b, c = sides
    @valid = a > 0 && b > 0 && c > 0 && a + b >= c && a + c >= b && b + c >= a
  end

  def equilateral?
    return false unless @valid
    a, b, c = @sides
    a == b && b == c
  end

  def isosceles?
    return false unless @valid
    a, b, c = @sides
    a == b || a == c || b == c
  end

  def scalene?
    return false unless @valid
    a, b, c = @sides
    a != b && b != c && a != c
  end
  
end
