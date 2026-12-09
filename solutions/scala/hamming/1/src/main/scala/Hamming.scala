object Hamming:
  def distance(dnaStrandOne: String, dnaStrandTwo: String): Option[Int] = 
    Option.when(dnaStrandOne.size == dnaStrandTwo.size)(
      dnaStrandOne.lazyZip(dnaStrandTwo).count {case (c1, c2) => c1 != c2}
    )