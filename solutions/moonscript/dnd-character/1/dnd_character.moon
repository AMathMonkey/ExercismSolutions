import fold from require "moon"

modifier = (score) ->
  math.floor (score - 10) / 2

ability = ->
  rolls = [math.random 6 for _ = 1, 4]
  (fold rolls, (a, b) -> a + b) - math.min table.unpack rolls

{
  :modifier
  :ability
  character: ->
    constitution = ability!
    {
      strength: ability!
      dexterity: ability!
      :constitution
      intelligence: ability!
      wisdom: ability!
      charisma: ability!
      hitpoints: 10 + modifier constitution
    }
}
