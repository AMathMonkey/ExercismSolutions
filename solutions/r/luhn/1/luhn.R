# Determine whether the number is valid.
is_valid <- function(input) {
  even <- FALSE
  sum <- 0
  digits.seen <- 0
  for (i in nchar(input):1) {
    c <- substr(input, i, i)
    if (c == " ") next
    if (is.na(n <- as.integer(c))) return(FALSE)
    digits.seen <- digits.seen + 1
    if (even) {
      n <- n * 2
      if (n > 9) n <- n - 9
    }
    sum <- sum + n
    even <- !even
  }
  digits.seen > 1 && sum %% 10 == 0
}
