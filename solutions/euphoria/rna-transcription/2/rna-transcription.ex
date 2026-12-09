include std/sequence.e

public function to_rna(sequence dna)
  return mapping(dna, "GCTA", "CGAU")
end function
