import gleam/int
import gleam/string

pub fn valid(value: String) -> Bool {
  valid_loop(string.reverse(value), 0, False, 0)
}

fn valid_loop(value: String, digits: Int, double: Bool, sum: Int) -> Bool {
  case string.pop_grapheme(value) {
    Error(_) -> digits > 1 && sum % 10 == 0
    Ok(#(c, rest)) -> {
      case int.parse(c) {
        Ok(d) -> valid_loop(rest, digits + 1, !double, sum + case double {
          True -> case d * 2 {
            x if x > 9 -> x - 9
            x -> x
          }
          False -> d
        }) 
        Error(_) if c == " " -> valid_loop(rest, digits, double, sum)
        _ -> False
      }
    }
  }  
}
