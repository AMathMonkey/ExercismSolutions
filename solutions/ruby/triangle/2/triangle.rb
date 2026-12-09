module ValidTriangle
  def equilateral?
    a, b, c = @sides
    a == b && b == c
  end

  def isosceles?
    a, b, c = @sides
    a == b || a == c || b == c
  end

  def scalene?
    a, b, c = @sides
    a != b && b != c && a != c
  end
end

module InvalidTriangle
  [:equilateral?, :isosceles?, :scalene?].each do |m|
    define_method(m) do
      false
    end
  end
end

class Triangle
  def initialize(sides)
    @sides = sides
    a, b, c = sides
    if a > 0 && b > 0 && c > 0 && a + b >= c && a + c >= b && b + c >= a
      extend ValidTriangle
    else
      extend InvalidTriangle
    end
  end  
end
