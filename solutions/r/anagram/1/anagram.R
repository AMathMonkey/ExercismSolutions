anagram <- function(subject, candidates) {
  subject <- tolower(subject)
  sortedSubject <- paste(sort(unlist(strsplit(subject, ""))), collapse="")
  filterer <- Vectorize(function(cand) {
    cand <- tolower(cand)
    if (cand == subject) return(FALSE)
    sortedSubject == paste(sort(unlist(strsplit(cand, ""))), collapse="")
  })
  result <- candidates[filterer(candidates)]
  if (length(result) == 0) NULL else result # I consider this a bug in the tests
}
