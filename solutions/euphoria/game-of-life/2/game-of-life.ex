include std/math.e
include std/sequence.e

public function tick(sequence matrix)
  sequence next = matrix
  integer rows = length(matrix)
  integer cols = 0
  if rows then cols = length(matrix[1]) end if
  for i = 1 to rows do
    for j = 1 to cols do
      integer n = 0
      sequence rowslice = slice(matrix, i-1, i+1)
      for j1 = max({j-1, 1}) to min({j+1, cols}) do
        n += sum(vslice(rowslice, j1, 1))
      end for
      n -= matrix[i][j]
      if (matrix[i][j] and n = 2) or n = 3 then next[i][j] = 1
      else next[i][j] = 0 end if
    end for
  end for
  return next
end function
