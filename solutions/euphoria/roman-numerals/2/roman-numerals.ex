constant PAIRS = {
  {1000, "M"},
  {900, "CM"},
  {500, "D"},
  {400, "CD"},
  {100, "C"},
  {90, "XC"},
  {50, "L"},
  {40, "XL"},
  {10, "X"},
  {9, "IX"},
  {5, "V"},
  {4, "IV"},
  {1, "I"}
}

public function roman(integer val)
  sequence result = ""
  while 1 label "outer" do
    for i = 1 to length(PAIRS) label "inner" do
      object next_state = iterate(PAIRS[i], val, result)
      if atom(next_state) then continue "inner" end if
      val = next_state[1]
      result = next_state[2]
      continue "outer"
    end for
    return result
  end while
end function

function iterate(sequence pair, integer val, sequence result)
  if val >= pair[1] then
    return {val - pair[1], result & pair[2]}
  else 
    return 0
  end if
end function