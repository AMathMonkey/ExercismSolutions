import gleam/dict.{type Dict}
import gleam/list
import gleam/string
import gleam/result

pub fn nucleotide_count(dna: String) -> Result(Dict(String, Int), Nil) {
  let init = "ACGT" |> string.to_graphemes |> list.map(fn(c) {#(c, 0)}) |> dict.from_list
  dna |> string.to_graphemes |> list.try_fold(init, fn(acc, c) {
    use count <- result.map(dict.get(acc, c))
    dict.insert(acc, c, count + 1)
  })
}
