fn append_helper(first: List(a), second: List(a)) -> List(a) {
    case first {
      [] -> second
      [e, ..rest] -> append_helper(rest, [e, ..second])
    }
}

pub fn append(first first: List(a), second second: List(a)) -> List(a) {
  append_helper(reverse(first), second)
}

fn concat_helper(lists: List(List(a)), result: List(a)) -> List(a) {
  case lists {
    [] -> result
    [li, ..rest] -> concat_helper(rest, append(li, result))
  }
}

pub fn concat(lists: List(List(a))) -> List(a) {
  concat_helper(reverse(lists), [])
}

pub fn filter(list: List(a), function: fn(a) -> Bool) -> List(a) {
  foldr(over: list, from: [], with: fn(acc, e) {
    case function(e) {
      True -> [e, ..acc]
      False -> acc
    }
  })
}

fn length_helper(list: List(a), result: Int) -> Int {
  case list {
    [] -> result
    [_, ..rest] -> length_helper(rest, result + 1)
  }
}

pub fn length(list: List(a)) -> Int {
  length_helper(list, 0)
}

pub fn map(list: List(a), function: fn(a) -> b) -> List(b) {
  foldr(over: list, from: [], with: fn(acc, e) { [function(e), ..acc] })
}

pub fn foldl(
  over list: List(a),
  from initial: b,
  with function: fn(b, a) -> b,
) -> b {
  case list {
    [] -> initial
    [v, ..rest] -> foldl(over: rest, from: function(initial, v), with: function)
  }
}

pub fn foldr(
  over list: List(a),
  from initial: b,
  with function: fn(b, a) -> b,
) -> b {
  case list {
    [] -> initial
    [v, ..rest] -> function(foldr(over: rest, from: initial, with: function), v)
  }
}

pub fn reverse(list: List(a)) -> List(a) {
  foldl(over: list, from: [], with: fn(acc, e) { [e, ..acc] })
}
