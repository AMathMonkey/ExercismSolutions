object Luhn:
  def valid(s: String): Boolean =
    s.foldLeft(Option(List[Int]()))((acc, c) => acc.flatMap(li =>
      if c == ' ' then Some(li) else if c.isDigit then Some(c.asDigit +: li) else None))
    .flatMap(li =>
      Option.when(li.size > 1)(
        li.lazyZip(LazyList.continually(Seq(false, true)).flatten).map {case (i, double) => 
          if double then i * 2 match
            case x if x > 9 => x - 9
            case x => x
          else i
        }.sum % 10 == 0
      )
    ).getOrElse(false)
