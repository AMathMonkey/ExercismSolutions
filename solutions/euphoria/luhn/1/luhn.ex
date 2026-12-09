include std/math.e

function sanitize(sequence s)
  sequence result = {}
  for i = 1 to length(s) do
    if s[i] >= '0' and s[i] <= '9' then
      result = append(result, s[i])
    elsif s[i] != ' ' then 
      return 0
    end if
  end for
  return result
end function

public function valid(sequence s)
  object s1 = sanitize(s)
  if atom(s1) then return s1 end if
  integer len = length(s1)
  if len <= 1 then return 0 end if
  integer sum = 0
  for i = 1 to len do
    integer d = s1[len - i + 1] - '0'
    if is_even(i) then
      d *= 2
      if d > 9 then d -= 9 end if
    end if
    sum += d
  end for
  return not remainder(sum, 10)
end function
