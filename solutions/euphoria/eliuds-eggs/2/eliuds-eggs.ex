include std/convert.e
include std/math.e

public function eggCount(integer number) 
  return sum(int_to_bits(number))
end function
