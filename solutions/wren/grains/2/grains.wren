class Grains {
  static square(num) {
    if (num < 1 || num > 64) Fiber.abort("square must be between 1 and 64")
    return 2.pow(num - 1)
  }

  static total { (1..64).map{|x| square(x) }.reduce{|acc, x| acc + x } }
}
