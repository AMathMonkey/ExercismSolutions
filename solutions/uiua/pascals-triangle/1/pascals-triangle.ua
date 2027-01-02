NextRow ← + ⊃⊂˜⊂ 0

# Return the first N rows of Pascal's triangle.
# Rows ? NumberOfRows
Triangle ← |1 ⨬({}|⍥(⊸⍚NextRow) ⊙(□[1])) ⊸>0
