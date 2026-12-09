import gleam/int
import gleam/list
import gleam/option
import gleam/pair
import gleam/string

const mappings = [#(3, "Pling"), #(5, "Plang"), #(7, "Plong")]

pub fn convert(number: Int) -> String {
  mappings 
  |> list.filter_map(fn (p) { 
    case number % pair.first(p) == 0 {
      True -> Ok(pair.second(p))
      False -> Error(Nil)
    }  
  })
  |> string.join(with: "")
  |> string.to_option
  |> option.lazy_unwrap(fn() { int.to_string(number) })
}
