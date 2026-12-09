sieve <- function(limit) {
  if (limit < 2) return(NULL)
  marked <- integer(limit)
  range <- 2:limit
  for (i in range) if ((i2 <- i * 2) <= limit) 
    marked[seq(i2, limit, by=i)] <- TRUE
  range[!marked[range]]
}
