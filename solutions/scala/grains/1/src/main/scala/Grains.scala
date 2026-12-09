object Grains:
  def square(n: Int): Option[BigInt] = 
    Option.when(n >= 1 && n <= 64)(BigInt(1) << (n - 1))

  def total: BigInt = 
    (1 to 64).view.collect(square(_).orNull).sum
