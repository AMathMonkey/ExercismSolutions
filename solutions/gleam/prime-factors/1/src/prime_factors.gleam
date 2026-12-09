import gleam/list

pub fn factors(value: Int) -> List(Int) {
  factors_loop(value, [])
}

fn factors_loop(value: Int, acc: List(Int)) -> List(Int) {
  case value > 1 {
    True -> {
      let f = find_smallest_factor(value)
      factors_loop(value / f, [f, ..acc])
    }
    False -> list.reverse(acc)
  }
}

fn find_smallest_factor(value: Int) -> Int {
  find_smallest_factor_loop(value, 2)
}

fn find_smallest_factor_loop(value: Int, candidate: Int) -> Int {
  case value % candidate {
    0 -> candidate
    _ -> find_smallest_factor_loop(value, candidate + 1)
  }
}
