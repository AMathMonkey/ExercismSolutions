public function my_find(sequence values, atom value)
  integer index, left, right
  left = 1
  right = length(values)
  while left <= right do
    index = left + floor((right - left) / 2)
    if values[index] > value then
      right = index - 1
    elsif values[index] < value then
      left = index + 1
    else
      return index
    end if
  end while
  return -1
end function
