import gleam/list.{reverse}

pub fn keep(list: List(t), predicate: fn(t) -> Bool) -> List(t) {
  do_keep(list, [], predicate)
}

fn do_keep(list: List(t), acc: List(t), predicate: fn(t) -> Bool) -> List(t) {
  case list {
    [] -> reverse(acc)
    [elem, ..rest] -> {
      case predicate(elem) {
        True -> do_keep(rest, [elem, ..acc], predicate)
        False -> do_keep(rest, acc, predicate)
      }
    }
  }
}

pub fn discard(list: List(t), predicate: fn(t) -> Bool) -> List(t) {
  keep(list, fn(x) {!predicate(x)})
}
