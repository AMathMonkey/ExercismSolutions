score <- function(x, y) {
  dist <- sqrt(x ^ 2 + y ^ 2)
  if (dist > 10) {
    0
  } else if (dist > 5) {
    1
  } else if (dist > 1) {
    5
  } else {
    10
  }
}
