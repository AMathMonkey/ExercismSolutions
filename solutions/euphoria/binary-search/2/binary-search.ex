public function my_find(sequence values, atom value)
  integer index, left, right
  left = 1
  right = length(values)
  while left <= right do
    index = left + floor((right - left) / 2)
    switch compare(value, values[index]) do
      case -1 then right = index - 1
      case 1 then left = index + 1
      case else return index
    end switch
  end while
  return -1
end function
