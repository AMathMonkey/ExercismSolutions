class DNA(val s: String):
  def nucleotideCounts =
    val initial: Either[String, Map[Char, Int]] = Right(Map('A' -> 0, 'C' -> 0, 'G' -> 0, 'T' -> 0))
    s.foldLeft(initial)((eitherCounts, nuc) =>
      eitherCounts.flatMap(counts => 
        counts.get(nuc).map(count => counts.updated(nuc, count + 1)).toRight("invalid nucleotide in string")))
