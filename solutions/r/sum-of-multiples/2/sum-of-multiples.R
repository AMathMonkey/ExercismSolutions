sum_of_multiples <- function(factors, limit) {
  result <- c()
  for (f in factors) if (f <= limit - 1) {
    toInsert <- seq(f, limit - 1, by=f)
    result[0:length(toInsert) + length(result) + 1] <- toInsert
  }
  sum(unique(result))
}
