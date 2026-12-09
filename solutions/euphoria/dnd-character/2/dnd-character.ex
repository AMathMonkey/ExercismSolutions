include "std/math.e"

enum STRENGTH, DEXTERITY, CONSTITUTION, INTELLIGENCE, WISDOM, CHARISMA, HITPOINTS

public function modifier(integer score)
  return floor((score - 10) / 2)
end function

public function ability()
  sequence seq = {}
  for i = 1 to 4 do
    seq = append(seq, rand(6))
  end for
  return sum(seq) - min(seq)
end function

public function new_character()
  integer constitution = ability()
  return {
    ability(),
    ability(),
    constitution,
    ability(),
    ability(),
    ability(),
    10 + modifier(constitution)
  }
end function

public function get_strength(sequence character)
  return character[STRENGTH]
end function

public function get_dexterity(sequence character)
  return character[DEXTERITY]
end function

public function get_constitution(sequence character)
  return character[CONSTITUTION]
end function

public function get_intelligence(sequence character)
  return character[INTELLIGENCE]
end function

public function get_wisdom(sequence character)
  return character[WISDOM]
end function

public function get_charisma(sequence character)
  return character[CHARISMA]
end function

public function get_hitpoints(sequence character)
  return character[HITPOINTS]
end function
