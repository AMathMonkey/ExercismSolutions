import gleam/string
import gleam/list
import gleam/set
import gleam/order

pub fn is_pangram(sentence: String) -> Bool {
  sentence
  |> string.lowercase
  |> string.to_graphemes 
  |> list.fold(set.new(), fn(acc, c) {
    case string.compare(c, "a") == order.Lt || string.compare(c, "z") == order.Gt {
      True -> acc
      False -> set.insert(acc, c)
    }
  })
  |> set.size == 26
}
