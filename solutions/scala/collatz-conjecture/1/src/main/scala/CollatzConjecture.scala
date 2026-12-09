object CollatzConjecture:
  def steps(n: Int): Option[Int] = 
    def rec(n: Int, acc: Int): Int = n match
      case 1 => acc
      case n if n % 2 == 0 => rec(n / 2, acc + 1)
      case _ => rec(3 * n + 1, acc + 1)
    Option.when(n > 0)(rec(n, 0))
