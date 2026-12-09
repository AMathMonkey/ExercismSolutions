to_rna <- function(dna) {
  vapply(unlist(strsplit(dna, "")), function(c) {
    switch(c, G="C", C="G", T="A", A="U", stop("Invalid input"))
  }, character(1)) |> paste(collapse="")
}
