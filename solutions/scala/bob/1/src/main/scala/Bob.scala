object Bob:
  def response(statement: String): String =
    val s = statement.trim
    val question = s.lastOption.exists(_ == '?')
    val yelling = !s.exists(_.isLower) && s.exists(_.isUpper)
    if yelling && question then "Calm down, I know what I'm doing!"
    else if yelling then "Whoa, chill out!"
    else if question then "Sure."
    else if s.isEmpty then "Fine. Be that way!"
    else "Whatever."
