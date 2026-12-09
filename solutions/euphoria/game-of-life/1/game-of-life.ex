public function tick(sequence matrix)
  sequence next = matrix
  integer rows = length(matrix)
  integer cols = 0
  if rows then cols = length(matrix[1]) end if
  for i = 1 to rows do
    for j = 1 to cols do
      integer n = 0
      integer left = j > 1
      integer right = j < length(matrix[i])
      integer top = i > 1
      integer bottom = i < length(matrix[i])
      if top and matrix[i-1][j] then n += 1 end if
      if left and top and matrix[i-1][j-1] then n += 1 end if
      if left and matrix[i][j-1] then n += 1 end if
      if left and bottom and matrix[i+1][j-1] then n += 1 end if
      if right and top and matrix[i-1][j+1] then n += 1 end if
      if right and matrix[i][j+1] then n += 1 end if
      if right and bottom and matrix[i+1][j+1] then n += 1 end if
      if bottom and matrix[i+1][j] then n += 1 end if
      if (matrix[i][j] and n = 2) or n = 3 then next[i][j] = 1
      else next[i][j] = 0 end if
    end for
  end for
  return next
end function
