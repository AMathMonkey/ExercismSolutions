class Darts {
  static magnitude(x, y) { (x.pow(2) + y.pow(2)).sqrt }
  
  static score(x,y) {
    var mag = magnitude(x, y)
    if (mag <= 1) return 10
    if (mag <= 5) return 5
    if (mag <= 10) return 1
    return 0
  }
}