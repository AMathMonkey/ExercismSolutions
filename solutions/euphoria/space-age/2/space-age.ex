include std/search.e

constant RATIOS = {
  {"Mercury", 0.2408467},
  {"Venus", 0.61519726},
  {"Earth", 1.0},
  {"Mars", 1.8808158},
  {"Jupiter", 11.862615},
  {"Saturn", 29.447498},
  {"Uranus", 84.016846},
  {"Neptune", 164.79132}
}

public function ageOn(sequence planet, integer seconds)
  atom ratio = vlookup(planet, RATIOS, 1, 2)
  if not ratio then return ratio end if
  return seconds / 31557600 / ratio
end function
