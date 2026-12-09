import scala.util.boundary, boundary.break

object Luhn:
  def valid(s: String): Boolean = boundary:
    val digits = s.foldLeft(List[Int]()) {(li, c) => c.asDigit match
      case x if x >= 0 && x <= 9 => x +: li
      case _ if c == ' ' => li
      case _ => break(false)
    }
    digits.lengthIs > 1 && 
      digits.zip(LazyList.continually(Seq(false, true)).flatten)
        .map {case (i, double) => 
          if double then i * 2 match
            case x if x > 9 => x - 9
            case x => x
          else i
        }.sum % 10 == 0
