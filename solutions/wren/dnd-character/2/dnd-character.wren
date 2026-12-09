import "random" for Random
var RAND = Random.new()

class Util {
  static abilityModifier(n) {
    if (n < 3) Fiber.abort("Ability scores must be at least 3")
    if (n > 18) Fiber.abort("Ability scores can be at most 18")
    return ((n - 10) / 2).floor
  }
}

class Character {
  static rollAbility() {
    var rolls = List.filled(4, 0)
    for (i in 0...4) {
      rolls[i] = RAND.int(1, 7)
    }
    rolls.sort()
    return rolls.skip(1).reduce(0){|acc, n| acc + n}
  }

  construct new() {
    _strength = Character.rollAbility()
    _dexterity = Character.rollAbility()
    _constitution = Character.rollAbility()
    _intelligence = Character.rollAbility()
    _wisdom = Character.rollAbility()
    _charisma = Character.rollAbility()
    _hitpoints = 10 + Util.abilityModifier(_constitution)
  }

  strength { _strength }

  dexterity { _dexterity }

  constitution { _constitution }

  intelligence { _intelligence }

  wisdom { _wisdom }

  charisma { _charisma }

  hitpoints { _hitpoints }
}
