raindrops <- function(number) {
  result <- c(
    if (number %% 3 == 0) "Pling" else c(),
    if (number %% 5 == 0) "Plang" else c(),
    if (number %% 7 == 0) "Plong" else c()
  )
  if (length(result) == 0) as.character(number)
  else paste(result, collapse="")
}
