import gleam/int
import gleam/result
import gleam/string

pub fn is_valid(isbn: String) -> Bool {
  case sum(isbn) {
    Ok(s) -> s % 11 == 0
    _ -> False
  }
}

type Char {
  Digit(v: Int)
  X
  Dash
  Invalid
}

fn classify(char: String) -> Char {
  case char {
    "X" -> X
    "-" -> Dash
    _ -> int.parse(char) |> result.map(Digit) |> result.unwrap(Invalid)
  }
}

fn sum(isbn: String) -> Result(Int, Nil) {
  sum_loop(string.to_graphemes(isbn), 0, 10)
}

fn sum_loop(chars: List(String), acc: Int, i: Int) -> Result(Int, Nil) {
  case chars {
    _ if i < 0 -> Error(Nil)
    [c, ..rest] -> case classify(c) {
      Digit(v) -> sum_loop(rest, acc + v * i, i - 1)
      X if i == 1 -> sum_loop(rest, acc + 10, i - 1)
      Dash -> sum_loop(rest, acc, i)
      _ -> Error(Nil)
    }  
    [] if i == 0 -> Ok(acc)
    [] -> Error(Nil)
  }
}
