import gleam/string

pub fn is_paired(value: String) -> Bool {
  is_paired_loop(value |> string.to_graphemes, [])
}

fn is_paired_loop(value: List(String), stack: List(String)) -> Bool {
  case value {
    [] -> stack == []
    [c, ..rest] -> {
      case c {
        x if x == "{" || x == "[" || x == "(" -> is_paired_loop(rest, [c, ..stack])
        x if x == "}" || x == "]" || x == ")" -> case check_stack(closing_to_opening(c), stack) { 
          Ok(new_stack) -> is_paired_loop(rest, new_stack)
          _ -> False
        }
        _ -> is_paired_loop(rest, stack)
      }
    }
  }
}

fn check_stack(c: String, stack: List(String)) -> Result(List(String), Nil) {
  case stack {
    [c1, ..rest] if c1 == c -> Ok(rest)
    _ -> Error(Nil)
  }
}

fn closing_to_opening(c: String) -> String {
  case c {
    "}" -> "{"
    ")" -> "("
    "]" -> "["
    _ -> panic as "Called with non-closing character"
  }
}
