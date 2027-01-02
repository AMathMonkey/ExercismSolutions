# Count the four nucleotides in a DNA string
# Counts ? DNA
NucleotideCounts ← |1 (
  ⊸⊞= ⊙"ACGT"
  ⟜(⍤"invalid nucleotide in strand" ¬/+¬/+⍉)
  ˜map/+
)
