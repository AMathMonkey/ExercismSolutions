import sequtils
import bitops
  
type
  Allergen* = enum
    Eggs, Peanuts, Shellfish, Strawberries, Tomatoes, Chocolate, Pollen, Cats

proc isAllergicTo*(score: int, allergen: Allergen): bool =
  for i, a in Allergen.toSeq:
    if a == allergen: return testBit(score, i)
  false

proc allergies*(score: int): set[Allergen] =
  for i, a in Allergen.toSeq:
    if testBit(score, i): result.incl(a)
