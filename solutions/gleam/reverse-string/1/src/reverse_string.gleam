import gleam/string
import gleam/result

pub fn reverse(value: String) -> String {
  do_reverse(value, "")
}

fn do_reverse(value: String, acc: String) {
  case string.first(value) {
    Error(_) -> acc
    Ok(c) -> do_reverse(string.drop_start(value, 1), string.append(c, acc))
  }
}