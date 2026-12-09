nucleotide_count <- function(input) {
  stopifnot(!grep("[^ACGT]", input))
  result <- table(unlist(strsplit(input, "")))
  letters <- rownames(result)
  for (letter in c('A', 'C', 'T', 'G'))
    if (!(letter %in% letters)) result[letter] <- 0
  as.list(result)
}
