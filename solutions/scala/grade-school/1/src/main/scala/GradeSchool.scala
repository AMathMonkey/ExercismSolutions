import scala.collection.mutable.{Map, ListBuffer}

class School {
  type DB = Map[Int, Seq[String]]

  val myDB = Map[Int, ListBuffer[String]]()
  
  def add(name: String, g: Int) = myDB.getOrElseUpdate(g, ListBuffer[String]()) += name

  def db: DB = myDB.asInstanceOf[DB]

  def grade(g: Int): Seq[String] = myDB.getOrElse(g, ListBuffer()).toSeq

  def sorted: DB = myDB.map {case (k, v) => k -> v.sorted.toSeq}
}
