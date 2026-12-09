include std/convert.e
include std/types.e

public function is_valid(sequence isbn)
  integer sum = 0
  integer mult = 10
  for i = 1 to length(isbn) do
    integer d = isbn[i]
    if d = '-' then 
      continue
    elsif char_test(d, {{'0', '9'}}) then
      sum += to_number(sprintf("%s", d)) * mult
    elsif d = 'X' and mult = 1 then
      sum += 10
    else
      return 0
    end if
    mult -= 1
  end for
  return mult = 0 and remainder(sum, 11) = 0
end function