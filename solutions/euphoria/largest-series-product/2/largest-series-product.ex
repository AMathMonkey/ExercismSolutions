include std/math.e

public function largestProduct(sequence digits, integer span)
  if span > length(digits) or span < 0 then return -1 end if
  for i = 1 to length(digits) do
    if digits[i] < '0' or digits[i] > '9' then return -1 end if
  end for
  integer maxp = 0
  for i = 1 to length(digits) - span + 1 do
    maxp = max({maxp, product(digits[i .. i + span - 1] - '0')})
  end for
  return maxp
end function
