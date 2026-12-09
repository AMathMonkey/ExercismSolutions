import gleam/dict.{type Dict}
import gleam/string
import gleam/list

pub fn transform(legacy: Dict(Int, List(String))) -> Dict(String, Int) {
  dict.fold(legacy, dict.new(), fn(acc, score, letters) {
    list.fold(letters, acc, fn(acc, letter) {
      acc |> dict.insert(string.lowercase(letter), score)
    })
  })
}
