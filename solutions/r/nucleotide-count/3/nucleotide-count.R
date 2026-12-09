nucleotide_count <- function(input) {
  valid <- c('A', 'C', 'T', 'G')
  result <- table(unlist(strsplit(input, "")))
  nucleotides <- rownames(result)
  stopifnot(all(nucleotides %in% valid))
  result[valid[!(valid %in% nucleotides)]] <- 0
  as.list(result)
}
