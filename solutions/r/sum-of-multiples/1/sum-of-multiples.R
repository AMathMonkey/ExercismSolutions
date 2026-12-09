sum_of_multiples <- function(factors, limit) {
  result <- c()
  for (f in factors) if (f <= limit - 1) 
    result <- c(result, seq(f, limit - 1, by=f))
  sum(unique(result))
}
