import scala.collection.mutable
import scala.util.Random

class Robot:
  var name = Robot.getName() 
  def reset(): Unit =
    Robot.cache(name.take(2)) += name.drop(2).toInt
    name = Robot.getName()

object Robot:
  private val rand = Random()
  val cache = ('A' to 'Z').view.flatMap: c => 
    val cs = c.toString
    ('A' to 'Z').map(d => (cs + d.toString) -> mutable.Set.from(0 to 999))
  match
    case x => mutable.Map.from(x)

  def getName() = 
    val letters = cache.iterator.filter(_(1).nonEmpty).map(_(0)).maxBy(_ => rand.nextDouble)
    val numbers = cache(letters).maxBy(_ => rand.nextDouble)
    cache(letters) -= numbers
    letters + "%03d".format(numbers)
