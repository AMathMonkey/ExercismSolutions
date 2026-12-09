object Darts:
  def score(x: Double, y: Double) =
    math.hypot(x, y) match
      case d if d <= 1 => 10
      case d if d <= 5 => 5
      case d if d <= 10 => 1
      case _ => 0