to_rna <- function(dna) {
  if (grepl("[^ACGT]", dna)) stop("Invalid nucleotide")
  chartr("GCTA", "CGAU", dna)
}
