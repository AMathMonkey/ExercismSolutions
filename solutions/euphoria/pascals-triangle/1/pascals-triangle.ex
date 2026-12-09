public function rows(integer count)
  if not count then return {} end if
  sequence result = {{1}}
  for _rownum = 2 to count do
    sequence prev = result[$]
    sequence next = {}
    for i = 1 to length(prev) + 1 do
      integer sum = 0
      if i > 1 then sum += prev[i - 1] end if
      if i <= length(prev) then sum += prev[i] end if
      next = append(next, sum)
    end for
    result = append(result, next)
  end for
  return result
end function
