import gleam/list
import gleam/order
import gleam/result
import gleam/string

pub fn rotate(shift_key: Int, text: String) -> String {
  text
  |> string.to_graphemes
  |> list.map(rotate_one(_, shift_key))
  |> string.concat
}

fn rotate_one(char: String, key: Int) -> String {
  let upper = string.compare(char, "A") != order.Lt && string.compare(char, "Z") != order.Gt
  let lower = string.compare(char, "a") != order.Lt && string.compare(char, "z") != order.Gt
  let char_to_int = fn (char) {
    char
    |> string.to_utf_codepoints 
    |> list.first 
    |> result.map(string.utf_codepoint_to_int) 
  }
  let base = case upper, lower {
    True, False -> char_to_int("A") 
    False, True -> char_to_int("a")
    _, _ -> Error(Nil)
  }
  case base {
    Error(_) -> char
    Ok(base_i) -> {
      let assert Ok(i) = char_to_int(char)
      let assert Ok(cp) = string.utf_codepoint({i - base_i + key} % 26 + base_i)
      string.from_utf_codepoints([cp])
    }
  }
}
