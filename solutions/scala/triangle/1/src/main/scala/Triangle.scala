class Triangle(val a: Double, val b: Double, val c: Double):
  val valid = a > 0 && b > 0 && c > 0 && a + b >= c && a + c >= b && b + c >= a
  val equilateral = valid && a == b && b == c
  val isosceles = valid && (a == b || b == c || a == c)
  val scalene = valid && !equilateral && !isosceles
  