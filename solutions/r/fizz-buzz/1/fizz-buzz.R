fizz_buzz <- function(n) {
  Vectorize(function(i) {
    mod3 <- i %% 3 == 0
    mod5 <- i %% 5 == 0
    if (mod3 && mod5) "Fizz Buzz"
    else if (mod3) "Fizz"
    else if (mod5) "Buzz"
    else as.character(i)
  })(1:n)
}
