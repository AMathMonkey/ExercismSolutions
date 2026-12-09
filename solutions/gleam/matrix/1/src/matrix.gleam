import gleam/int
import gleam/list
import gleam/result
import gleam/string

pub fn row(index: Int, string: String) -> Result(List(Int), Nil) {
  use row <- result.try(string |> string.split("\n") |> list.drop(index - 1) |> list.first) 
  row |> string.split(" ") |> list.try_map(int.parse)
}

pub fn column(index: Int, string: String) -> Result(List(Int), Nil) {
  string |> string.split("\n") |> list.try_map(fn (r) { 
    use i <- result.try(r |> string.split(" ") |> list.drop(index - 1) |> list.first)
    int.parse(i)
  })
}
