word_count <- function(input) {
  matches <- regmatches(tolower(input), gregexpr("[A-Za-z0-9](?:'?[A-Za-z0-9])*", input))
  as.list(table(matches))
}
