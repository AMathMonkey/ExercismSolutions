square_of_sum <- function(n) {
  return((n * (n + 1) / 2) ** 2)
}

sum_of_squares <- function(n) {
  return(n * (n + 1) * (2 * n + 1) / 6)
}

difference_of_squares <- function(n) {
  return(square_of_sum(n) - sum_of_squares(n))
}
