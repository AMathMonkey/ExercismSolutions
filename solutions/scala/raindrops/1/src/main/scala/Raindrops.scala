object Raindrops:
  val mappings = List(3 -> "Pling", 5 -> "Plang", 7 -> "Plong")
  def convert(n: Int): String =
    val result = mappings.collect: 
      case (i, s) if n % i == 0 => s
    .mkString
    if result.isEmpty then n.toString else result
