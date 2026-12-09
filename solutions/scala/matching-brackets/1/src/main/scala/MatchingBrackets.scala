object MatchingBrackets:
  val mappings = Map(')' -> '(', ']' -> '[', '}' -> '{')
  def isPaired(brackets: String): Boolean =
    def recur(stack: List[Char], input: List[Char]): Boolean = input match
      case Nil => stack.isEmpty
      case c :: rest => mappings.get(c) match 
        case Some(opening) => stack.headOption.exists(_ == opening) && recur(stack.tail, rest)
        case None => recur(if mappings.values.exists(_ == c) then c :: stack else stack, rest)
    recur(List(), brackets.toList)
