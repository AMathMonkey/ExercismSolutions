pairs <- list(list(3, "Pling"), list(5, "Plang"), list(7, "Plong"))

raindrops <- function(number) {
  result <- ""
  for (p in pairs) {
    if (number %% p[[1]] == 0) result <- paste0(result, p[[2]])
  }
  if (nchar(result) == 0) as.character(number) else result
}
