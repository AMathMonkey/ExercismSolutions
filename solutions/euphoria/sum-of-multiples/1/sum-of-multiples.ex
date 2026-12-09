include std/math.e
include std/sequence.e

public function sum_of_multiples(sequence f, integer lim) 
  sequence nums = {}
  for i = 1 to length(f) do
    integer n = f[i]
    while n < lim and n > 0 do
      nums = add_item(n, nums)
      n += f[i]
    end while
  end for
  return sum(nums)
end function
