include std/sequence.e

public function primes(integer limit)
  sequence markers = repeat(1, limit)
  for i = 2 to limit do
    if markers[i] then
      integer i1 = i * 2
      while i1 <= limit do
        markers[i1] = 0
        i1 += i
      end while
    end if
  end for
  sequence result = {}
  for i = 2 to limit do
    if markers[i] then result = append(result, i) end if
  end for
  return result
end function
