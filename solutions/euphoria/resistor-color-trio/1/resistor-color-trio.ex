include std/search.e
include std/math.e
include std/utils.e
include std/convert.e
include std/sequence.e

constant ORDERING = {
  "black", "brown", "red",
  "orange", "yellow", "green",
  "blue", "violet", "grey", "white"
}

enum P_PREFIX, P_POWER_OF_10
constant PREFIXES = {
  {"giga", 9},
  {"mega", 6},
  {"kilo", 3}
}

function prefix_and_divide(atom n)
  sequence str = ""
  integer power_of_10 = 0
  if n <= 0 then
    return {str, power_of_10}
  end if
  atom m = log10(n)
  for i = 1 to length(PREFIXES) do
    if m >= PREFIXES[i][P_POWER_OF_10] then
      str = PREFIXES[i][P_PREFIX]
      power_of_10 = PREFIXES[i][P_POWER_OF_10]
      exit
    end if
  end for
  return {str, n / power(10, power_of_10)}
end function

enum PREFIX, DIVIDED
enum TENS, ONES, ZEROES

public function value(sequence colors)
  sequence indices = repeat(0, 3)
  for i = 1 to 3 do
    indices[i] = find(colors[i], ORDERING) - 1
  end for
  atom n = (10 * indices[TENS] + indices[ONES]) * power(10, indices[ZEROES])
  sequence pd = prefix_and_divide(n)
  return flatten({to_string(pd[DIVIDED]), " ", pd[PREFIX], "ohm", iif(pd[DIVIDED] = 1, "", "s")})
end function
