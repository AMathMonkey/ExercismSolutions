import gleam/string
import gleam/list
import gleam/set
import gleam/order

pub fn is_pangram(sentence: String) -> Bool {
  sentence
  |> string.lowercase
  |> string.to_graphemes
  |> list.filter(fn(c) {string.compare(c, "a") != order.Lt && string.compare(c, "z") != order.Gt})
  |> list.unique
  |> list.length == 26
}
