import gleam/string
import gleam/list
import gleam/result

pub fn distance(strand1: String, strand2: String) -> Result(Int, Nil) {
  use l <- result.map(list.strict_zip(string.to_graphemes(strand1), string.to_graphemes(strand2)))
  list.count(l, fn(tup) {let #(c1, c2) = tup c1 != c2})
}
