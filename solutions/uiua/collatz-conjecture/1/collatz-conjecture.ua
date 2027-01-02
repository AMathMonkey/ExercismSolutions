# Calculate the number of steps of a number using the Collatz Conjecture
# NumberOfSteps ? Number
Steps ← |1 (
  ⍤"only positive integers are allowed" ⊸±
  ◌⍢(⊙(+1)⨬(÷2|+1×3)⊸◿2|⊸>1) ⊙0
)
