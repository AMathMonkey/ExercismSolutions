include std/convert.e

public function eggCount(integer number) 
  sequence bits = int_to_bits(number)
  integer result = 0
  for i = 1 to length(bits) do
    result += bits[i]
  end for
  return result
end function
