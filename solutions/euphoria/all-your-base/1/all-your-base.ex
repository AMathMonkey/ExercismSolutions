include lib/errors.e

public function rebase(integer input_base, sequence input_digits, integer output_base)
  if input_base <= 1 then return {ERR, "input base must be >= 2"} end if
  if output_base <= 1 then return {ERR, "output base must be >= 2"} end if
  object base10 = to_base10(input_base, input_digits)
  if not atom(base10) then return {ERR, "all digits must satisfy 0 <= d < input base"} end if
  return {OK, base10_to_base(base10, output_base)}
end function

function to_base10(integer input_base, sequence input_digits)
  integer result = 0
  integer place_value = 1
  for i = length(input_digits) to 1 by -1 do
    if input_digits[i] < 0 or input_digits[i] >= input_base then return {} end if
    result += input_digits[i] * place_value
    place_value *= input_base
  end for
  return result
end function

function base10_to_base(integer base10, integer output_base)
  atom place = 1
  while place < base10 do
    place *= output_base
  end while
  sequence result = {}
  while place >= 1 do
    result = append(result, floor(base10 / place))
    base10 = remainder(base10, place)
    place /= output_base
  end while
  while length(result) > 1 and result[1] = 0 do
    result = tail(result)
  end while
  return result
end function
