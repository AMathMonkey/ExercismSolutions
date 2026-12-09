constant RATIOS = {
  "Mercury", 0.2408467,
  "Venus", 0.61519726,
  "Earth", 1.0,
  "Mars", 1.8808158,
  "Jupiter", 11.862615,
  "Saturn", 29.447498,
  "Uranus", 84.016846,
  "Neptune", 164.79132
}

public function ageOn(sequence planet, integer seconds)
  integer i = find(planet, RATIOS)
  if not i then return i end if
  return seconds / 31557600 / RATIOS[i + 1]
end function
