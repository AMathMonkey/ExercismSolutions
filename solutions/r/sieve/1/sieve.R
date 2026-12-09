sieve <- function(limit) {
  if (limit < 2) return(NULL)
  marked <- integer(limit)
  for (i in 2 : limit) {
    if ((i2 <- i * 2) <= limit) marked[seq(i2, limit, by=i)] <- TRUE
  } 
  (temp <- 2:limit)[!marked[temp]]
}
