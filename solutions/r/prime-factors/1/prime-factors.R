prime_factors <- function(number) {
  result <- c()
  for (i in 2:number) {
    if (i > number) break
    while (number %% i == 0) {
      number <- number / i
      result[length(result)+1] <- i
    }
  }
  result
}
