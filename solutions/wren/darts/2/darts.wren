class Darts {
  static score(x,y) {
    var mag = (x.pow(2) + y.pow(2)).sqrt
    if (mag <= 1) return 10
    if (mag <= 5) return 5
    if (mag <= 10) return 1
    return 0
  }
}