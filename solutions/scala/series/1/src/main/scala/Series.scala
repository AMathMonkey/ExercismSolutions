object Series:
  def slices(length: Int, s: String) = s.map(_.asDigit).sliding(length).toList
