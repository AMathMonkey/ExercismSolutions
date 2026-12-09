collatz_step_counter <- Vectorize(function(num) {
  stopifnot(num >= 1)
  result <- 0
  while (num > 1) {
    num <- if (num %% 2 == 0) num %/% 2 else 3 * num + 1
    result <- result + 1
  }
  result
})
