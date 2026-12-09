object Series:
  def largestProduct(span: Int, digitStr: String): Option[Int] =
    val digits = digitStr.view.filter(_.isDigit).map(_.asDigit).toList
    if (digits.size != digitStr.size || span > digits.size || span < 0) None
    else Some(digits.sliding(span).map(_.fold(1)(_ * _)).max)
