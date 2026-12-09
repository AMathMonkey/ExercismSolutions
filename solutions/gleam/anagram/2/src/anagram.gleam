import gleam/list
import gleam/string

pub fn find_anagrams(word: String, candidates: List(String)) -> List(String) {
  let #(lower, sorted) = normalize(word)
  list.filter(candidates, fn(cand) {
    let #(lower_cand, sorted_cand) = normalize(cand)
    lower_cand != lower && sorted_cand == sorted
  })
}

fn normalize(word: String) -> #(String, List(String)) {
  let lower = string.lowercase(word)
  #(lower, string.to_graphemes(lower) |> list.sort(string.compare))
}
