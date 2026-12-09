public function is_valid(sequence isbn)
  integer sum = 0
  integer mult = 10
  for i = 1 to length(isbn) do
    integer d = isbn[i]
    if d = '-' then 
      continue
    elsif d >= '0' and d <= '9' then
      sum += (d - '0') * mult
    elsif d = 'X' and mult = 1 then
      sum += 10
    else
      return 0
    end if
    mult -= 1
  end for
  return mult = 0 and remainder(sum, 11) = 0
end function
