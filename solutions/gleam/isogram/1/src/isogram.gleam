import gleam/list
import gleam/order
import gleam/result
import gleam/set
import gleam/string

pub fn is_isogram(phrase phrase: String) -> Bool {
  phrase 
  |> string.lowercase
  |> string.to_graphemes
  |> list.filter(fn (c) { string.compare(c, "a") != order.Lt && string.compare(c, "z") != order.Gt })
  |> list.try_fold(set.new(), fn (acc, c) {
    case set.contains(acc, c) {
      True -> Error(Nil)
      False -> Ok(set.insert(acc, c))
    }
  })
  |> result.is_ok
}
