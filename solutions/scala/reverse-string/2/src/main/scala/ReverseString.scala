object ReverseString:
  def reverse(str: String): String = (str.size - 1 to 0 by -1).map(str(_)).mkString
