object PrimeFactors:
  def factors(n: Long): List[Int] =
    def recur(n: Long, i: Int = 2): List[Int] = 
      if n < i then Nil
      else if n % i == 0 then i :: recur(n / i, i)
      else recur(n, i + 1)
    recur(n)
    