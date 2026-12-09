object ArmstrongNumbers:
  def isArmstrongNumber(n: Int): Boolean =
    val chars = n.toString
    chars.view.map(_.asDigit).map(math.pow(_, chars.size)).sum == n
