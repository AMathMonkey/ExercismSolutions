object Etl:
  def transform(scoreMap: Map[Int, Seq[String]]): Map[String, Int] =
    scoreMap.map((s, ls) => ls.map(_.toLowerCase -> s).toMap).reduce(_ ++ _)
