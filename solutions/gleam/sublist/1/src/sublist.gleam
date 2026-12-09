import gleam/list

pub type Comparison {
  Equal
  Unequal
  Sublist
  Superlist
}

pub fn sublist(compare list_a: List(a), to list_b: List(a)) -> Comparison {
  let len_a = list.length(list_a)
  case len_a - list.length(list_b) {
    0 -> case list_a == list_b {
      True -> Equal
      False -> Unequal
    }
    x if x < 0 -> case check_sublist(list_a, list_b, len_a, -x) {
      True -> Sublist
      False -> Unequal
    }
    x -> case check_sublist(list_b, list_a, len_a - x, x) {
      True -> Superlist
      False -> Unequal
    }
  }
}

fn check_sublist(smaller: List(a), larger: List(a), to_take: Int, size_diff: Int) -> Bool {
  case size_diff {
    x if x < 0 -> False
    _ -> case list.take(larger, to_take) == smaller {
      True -> True
      False -> check_sublist(smaller, list.drop(larger, 1), to_take, size_diff - 1)
    }
  }
}
