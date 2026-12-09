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
    for i = 1 to length(PAIRS) do
      if val >= PAIRS[i][1] then 
        result &= PAIRS[i][2]
        val -= PAIRS[i][1]
        continue "outer"
      end if
    end for
    return result
  end while
end function
