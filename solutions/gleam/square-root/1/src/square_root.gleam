pub fn square_root(radicand: Int) -> Int {
  square_root_loop(radicand, 1)
}

fn square_root_loop(radicand: Int, n: Int) -> Int {
  case n * n == radicand {
    True -> n
    False -> square_root_loop(radicand, n + 1)
  }
}
