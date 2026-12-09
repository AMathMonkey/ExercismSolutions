import gleam/dict.{type Dict}
import gleam/list
import gleam/option
import gleam/string
import gleam/result

pub fn nucleotide_count(dna: String) -> Result(Dict(String, Int), Nil) {
  let init = "ACGT" |> string.to_graphemes |> list.map(fn(c) {#(c, 0)}) |> dict.from_list |> Ok
  dna |> string.to_graphemes |> list.fold(init, fn(acc_result, c) {
    use acc <- result.try(acc_result)
    case acc |> dict.has_key(c) {
      True -> Ok(acc |> dict.upsert(c, fn(o) { option.unwrap(o, 0) + 1 }))
      False -> Error(Nil)
    }
  })
}
