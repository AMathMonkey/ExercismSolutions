# Score ? Value Letters Word 
MapToPoints ← |3 ×⊙/+⊙∊

# Calculate the scrabble score of a word
# Score ? Word
Score ← |1 /+[
  MapToPoints 1 "AEIOULNRST"
  ⤙MapToPoints 2 "DG"
  ⤙MapToPoints 3 "BCMP"
  ⤙MapToPoints 4 "FHVWY"
  ⤙MapToPoints 5 "K"
  ⤙MapToPoints 8 "JX"
  ⤙MapToPoints 10 "QZ"
] ⌵
