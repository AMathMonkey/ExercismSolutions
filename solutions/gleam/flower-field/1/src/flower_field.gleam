import gleam/int
import gleam/list
import gleam/set.{type Set}
import gleam/string

pub fn annotate(garden: String) -> String {
  let grid = string.split(garden, "\n") |> list.map(string.to_graphemes)
  let mines = grid |> list.index_fold(set.new(), fn (acc, row, i) {
    row |> list.index_fold(acc, fn (acc, c, j) {
      case c {
        "*" -> set.insert(acc, int.to_string(i) <> " " <> int.to_string(j))
        _ -> acc
      }
    })
  })
  grid |> list.index_map(fn (row, i) {
    row |> list.index_map(fn (c, j) {
      case c {
        "*" -> c
        _ -> {
          case [
            #(i - 1, j - 1), #(i, j - 1), #(i + 1, j - 1), 
            #(i - 1, j), #(i + 1, j), 
            #(i - 1, j + 1), #(i, j + 1), #(i + 1, j + 1)
          ] |> list.count(coord_in_set(mines, _)) {
            0 -> "_"
            x -> int.to_string(x)
          }
        }
      }
    }) |> string.concat
  }) |> string.join("\n")
}

fn coord_in_set(set: Set(String), tup: #(Int, Int)) -> Bool {
  let #(i, j) = tup
  set.contains(set, int.to_string(i) <> " " <> int.to_string(j))
}
