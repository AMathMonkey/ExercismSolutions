enum Bearing:
  case North, East, South, West

case class Robot(val bearing: Bearing, val coordinates: (Int, Int)):

  private def turn(i: Int) = Bearing.fromOrdinal(math.floorMod(bearing.ordinal + i, Bearing.values.length))

  def turnRight = Robot(turn(1), coordinates)
  def turnLeft = Robot(turn(-1), coordinates)

  def advance =
    val (x, y) = coordinates
    Robot(bearing, bearing match
      case Bearing.North => (x, y + 1)
      case Bearing.East => (x + 1, y)
      case Bearing.South => (x, y - 1)
      case Bearing.West => (x - 1, y))

  def simulate(s: String): Robot = s.headOption match
    case Some('L') => turnLeft.simulate(s.tail)
    case Some('R') => turnRight.simulate(s.tail)
    case Some('A') => advance.simulate(s.tail)
    case _ => this
