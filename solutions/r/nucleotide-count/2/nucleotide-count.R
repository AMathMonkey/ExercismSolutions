nucleotide_count <- function(input) {
  valid <- c('A', 'C', 'T', 'G')
  result <- setNames(rep(0, length(valid)), valid)
  for (letter in unlist(strsplit(input, ""))) {
    stopifnot(letter %in% valid)
    result[letter] <- result[letter] + 1
  }
  as.list(result)
}
