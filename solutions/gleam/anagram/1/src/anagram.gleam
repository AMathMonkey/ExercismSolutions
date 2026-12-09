import gleam/list
import gleam/string

pub fn find_anagrams(word: String, candidates: List(String)) -> List(String) {
  let lower = string.lowercase(word)
  let sorted = string.to_graphemes(lower) |> list.sort(string.compare)
  list.filter(candidates, fn(cand) {
    let lower_cand = string.lowercase(cand)
    lower_cand != lower && string.to_graphemes(lower_cand) |> list.sort(string.compare) == sorted
  })
}
