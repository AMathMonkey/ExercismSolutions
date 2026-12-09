object FlattenArray:
  def flatten(in: Any): List[Int] =
    val res = collection.mutable.ListBuffer[Int]()
    in match
      case i: Int => res += i
      case l: List[Any] => l.foreach(elem => res ++= flatten(elem))  
      case _ => ()
    res.toList
