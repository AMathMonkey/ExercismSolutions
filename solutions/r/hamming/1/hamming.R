# This is a stub function to take two strings
# and calculate the hamming distance
hamming <- function(strand1, strand2) {
  if (nchar(strand1) != nchar(strand2)) {
    error("Strands must be of equal length")
  }
  v1 <- unlist(strsplit(strand1, ""))
  v2 <- unlist(strsplit(strand2, ""))
  sum(v1 != v2)
}
