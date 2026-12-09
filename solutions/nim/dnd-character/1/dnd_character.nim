import random
import algorithm
import sequtils
import math
import sugar
  
type
  Character* = object
    strength*: int
    dexterity*: int
    constitution*: int
    intelligence*: int
    wisdom*: int
    charisma*: int
    hitpoints*: int

proc ability*: int =
  var rolls: seq[int] = collect:
    for _ in 1..4: rand(1..6)
  rolls.sort
  rolls[1 .. ^1].foldl(a + b, 0)

proc modifier*(n: int): int = (n - 10).floorDiv(2)

proc initCharacter*: Character =
  let constitution = ability()
  Character(
    strength: ability(),
    dexterity: ability(),
    constitution: constitution,
    intelligence: ability(),
    wisdom: ability(),
    charisma: ability(),
    hitpoints: 10 + constitution.modifier,
  )
    