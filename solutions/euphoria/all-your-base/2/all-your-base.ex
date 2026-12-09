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
  for i = 1 to length(input_digits) do
    if input_digits[i] < 0 or input_digits[i] >= input_base then return {} end if
    result = result * input_base + input_digits[i]
  end for
  return result
end function

function base10_to_base(integer base10, integer output_base)
  sequence result = {}
  while base10 > 0 do
    result = prepend(result, remainder(base10, output_base))
    base10 = floor(base10 / output_base)
  end while
  if length(result) = 0 then return {0}
  else return result end if
end function
