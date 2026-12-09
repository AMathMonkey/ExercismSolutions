import gleam/list.{reverse}

pub fn accumulate(list: List(a), fun: fn(a) -> b) -> List(b) {
  do_accumulate(list, [], fun)
}

fn do_accumulate(list: List(a), acc: List(b), fun: fn(a) -> b) -> List(b) {
  case list {
    [] -> reverse(acc)
    [elem, ..rest] -> do_accumulate(rest, [fun(elem), ..acc], fun)
  }
}
