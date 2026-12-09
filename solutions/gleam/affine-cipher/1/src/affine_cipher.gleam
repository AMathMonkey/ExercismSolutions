import gleam/list
import gleam/order
import gleam/result
import gleam/string

pub type Error {
  KeyNotCoprime(Int, Int)
}

pub fn encode(
  plaintext plaintext: String,
  a a: Int,
  b b: Int,
) -> Result(String, Error) {
  use _ <- result.map(find_mmi(a, b))
  let base = ascii_char_to_int("a")
  plaintext
  |> string.lowercase
  |> string.to_graphemes
  |> list.filter_map(fn (c) {
    case categorize(c) {
      Lower -> {
        let i = ascii_char_to_int(c) - base
        string.utf_codepoint({a * i + b} % 26 + base)
      }
      Digit -> c |> string.to_utf_codepoints |> list.first
      Other -> Error(Nil)
    }
  })
  |> string.from_utf_codepoints
  |> string.to_graphemes
  |> list.sized_chunk(5)
  |> list.map(string.concat)
  |> string.join(" ")
}

pub fn decode(
  ciphertext ciphertext: String,
  a a: Int,
  b b: Int,
) -> Result(String, Error) {
  use mmi <- result.map(find_mmi(a, b))
  let base = ascii_char_to_int("a")
  ciphertext 
  |> string.to_graphemes
  |> list.filter_map(fn (c) {
    case categorize(c) {
      Lower -> {
        let code = mmi * {{ascii_char_to_int(c) - base} - b} % 26
        string.utf_codepoint(base + case code < 0 { 
          True -> code + 26
          False -> code
        })
      }
      Digit -> string.to_utf_codepoints(c) |> list.first
      Other -> Error(Nil)
    }
  })
  |> string.from_utf_codepoints
}

type Category {
  Lower
  Digit
  Other
}

fn categorize(c: String) -> Category {
  case string.compare(c, "a") != order.Lt && string.compare(c, "z") != order.Gt {
    True -> Lower
    False -> case string.compare(c, "0") != order.Lt && string.compare(c, "9") != order.Gt {
      True -> Digit
      False -> Other
    }
  }
}

fn ascii_char_to_int(c: String) -> Int {
  let assert Ok(cp) = string.to_utf_codepoints(c) |> list.first
  string.utf_codepoint_to_int(cp)
}

fn find_mmi(a: Int, b: Int) -> Result(Int, Error) {
  find_mmi_loop(a, b, 1)
}

fn find_mmi_loop(a: Int, b: Int, i: Int) -> Result(Int, Error) {
  case i >= 26 {
    True -> Error(KeyNotCoprime(a, 26))
    False if {a * i} % 26 == 1 -> Ok(i) 
    False -> find_mmi_loop(a, b, i + 1)
  }
}
