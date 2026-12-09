import gleam/string

pub fn distance(strand1: String, strand2: String) -> Result(Int, Nil) {
  case string.length(strand1) != string.length(strand2) {
    True -> Error(Nil)
    False -> Ok(do_distance(strand1, strand2, 0))
  }
}

fn do_distance(strand1: String, strand2: String, acc: Int) -> Int {
  case string.first(strand1), string.first(strand2) {
    Ok(c1), Ok(c2) if c1 == c2 -> do_distance(string.drop_start(strand1, 1), string.drop_start(strand2, 1), acc)
    Ok(_c1), Ok(_c2) -> do_distance(string.drop_start(strand1, 1), string.drop_start(strand2, 1), acc + 1)
    Error(_), Error(_) -> acc
    _, _ -> panic
  }
}
