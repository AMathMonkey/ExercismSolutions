can_fast_attack = (knight_is_awake) -> not knight_is_awake

can_spy = (knight_is_awake, archer_is_awake, prisoner_is_awake) -> knight_is_awake or archer_is_awake or prisoner_is_awake

can_signal_prisoner = (archer_is_awake, prisoner_is_awake) -> not archer_is_awake and prisoner_is_awake

can_free_prisoner = (knight_is_awake, archer_is_awake, prisoner_is_awake, pet_dog_is_present) -> not archer_is_awake and (pet_dog_is_present or (not knight_is_awake and prisoner_is_awake))

mission_codename = (codename) -> codename or 'Operation Dawn'

{
  :can_fast_attack
  :can_spy
  :can_signal_prisoner
  :can_free_prisoner
  :mission_codename
}
