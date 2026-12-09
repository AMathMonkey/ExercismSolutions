class WordCount(wordRaw: String):
  val word = wordRaw.toLowerCase
  val wordRegex = "[a-z0-9](?:'*[a-z0-9])*".r
  def countWords = wordRegex.findAllIn(word).toSeq.groupBy(identity).mapValues(_.length).toMap
