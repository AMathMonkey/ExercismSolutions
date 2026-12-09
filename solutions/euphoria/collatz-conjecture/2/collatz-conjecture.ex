include "std/math.e"

public function steps(integer n)
  if n <= 0 then return "Only positive numbers are allowed" end if
  integer steps = 0
  while n > 1 do
    if is_even(n) then
      n /= 2
    else
      n = n * 3 + 1
    end if
    steps += 1
  end while
  return steps
end function
