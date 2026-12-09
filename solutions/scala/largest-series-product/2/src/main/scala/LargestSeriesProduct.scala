object Series:
  def largestProduct(span: Int, digitStr: String): Option[Int] =
    val digits = digitStr.view.filter(_.isDigit).map(_.asDigit).toList
    Option.when(digits.size == digitStr.size && span <= digits.size && span >= 0) {
      digits.sliding(span).map(_.fold(1)(_ * _)).max
    }
