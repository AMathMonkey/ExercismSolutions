object Etl:
  def transform(scoreMap: Map[Int, Seq[String]]): Map[String, Int] =
    scoreMap.flatMap((s, ls) => ls.map(_.toLowerCase -> s))
