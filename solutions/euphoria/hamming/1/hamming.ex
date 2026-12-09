public function distance(sequence left, sequence right)
  integer result
  if length(left) != length(right) then
    return "left and right strands must be of equal length"
  end if
  result = 0
  for i = 1 to length(left) do
    if left[i] != right[i] then
      result += 1
    end if
  end for
  return result
end function