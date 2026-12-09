is_isogram <- function(word) {
  word <- tolower(word)
  !anyDuplicated(unlist(regmatches(word, gregexpr("[a-z]", word))))
}
