object Pangrams:
  def isPangram(input: String): Boolean = 
    input.toLowerCase.filter(_.isLower).distinct.size == 26
