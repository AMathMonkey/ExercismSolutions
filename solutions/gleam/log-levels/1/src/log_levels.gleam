import gleam/string

fn split_on_delimiter(log_line: String) -> #(String, String) {
  let assert Ok(t) = string.split_once(log_line, "]: ")
  t
}

pub fn message(log_line: String) -> String {
  let #(_, message) = split_on_delimiter(log_line)
  string.trim(message)
}

pub fn log_level(log_line: String) -> String {
  let #(level, _) = split_on_delimiter(log_line)
  string.lowercase(string.drop_left(level, 1))
}

pub fn reformat(log_line: String) -> String {
  message(log_line) <> " (" <> log_level(log_line) <> ")" 
}
