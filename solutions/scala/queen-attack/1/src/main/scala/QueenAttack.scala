object Queen:
  def create(x: Int, y: Int): Option[Queen] =
    Option.when(Seq(x, y).forall(i => i >= 0 && i <= 7))(Queen(x, y))

case class Queen(x: Int, y: Int)

object QueenAttack:
  def canAttack(q1: Queen, q2: Queen): Boolean =
    q1.x == q2.x || q1.y == q2.y || (q1.x - q2.x).abs == (q1.y - q2.y).abs
