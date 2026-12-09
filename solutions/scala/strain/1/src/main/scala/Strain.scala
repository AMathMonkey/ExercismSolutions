object Strain:
  def keep[T](items: Seq[T], pred: T => Boolean): Seq[T] =
    def recur(acc: List[T], items: List[T]): List[T] = items match
      case Nil => acc.reverse.toSeq
      case n :: rest => recur(if pred(n) then n :: acc else acc, rest)
    recur(Nil, items.toList)

  def discard[T](items: Seq[T], pred: T => Boolean): Seq[T] =
    keep(items, x => !pred(x))
