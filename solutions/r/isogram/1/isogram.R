is_isogram <- function(word) {
  word <- tolower(word)
  all(table(regmatches(word, gregexpr("[a-z]", word))) == 1)
}
