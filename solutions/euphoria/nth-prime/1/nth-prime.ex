function is_prime(integer n)
  if n <= 2 then
    return n = 2
  end if
  for i = 2 to floor(n / 2) do
    if remainder(n, i) = 0 then
      return 0
    end if
  end for
  return 1
end function

public function prime(integer number)
  integer primes = 0
  integer i = 1
  while primes < number do
    i += 1
    if is_prime(i) then
      primes += 1
    end if
  end while
  return i
end function
