public function rows(integer count)
  sequence result = repeat({1}, count)
  for rownum = 2 to count do
    sequence prev = result[rownum - 1]
    sequence next = repeat(0, length(prev) + 1)
    for i = 1 to length(prev) + 1 do
      if i > 1 then next[i] += prev[i - 1] end if
      if i <= length(prev) then next[i] += prev[i] end if
    end for
    result[rownum] = next
  end for
  return result
end function
