public function roman(integer val)
  sequence result = ""
  while 1 do
    if val >= 1000 then
      result &= "M"
      val -= 1000
    elsif val >= 900 then
      result &= "CM"
      val -= 900
    elsif val >= 500 then
      result &= "D"
      val -= 500
    elsif val >= 400 then
      result &= "CD"
      val -= 400
    elsif val >= 100 then
      result &= "C"
      val -= 100
    elsif val >= 90 then
      result &= "XC"
      val -= 90
    elsif val >= 50 then
      result &= "L"
      val -= 50
    elsif val >= 40 then
      result &= "XL"
      val -= 40
    elsif val >= 10 then
      result &= "X"
      val -= 10
    elsif val >= 9 then
      result &= "IX"
      val -= 9
    elsif val >= 5 then
      result &= "V"
      val -= 5
    elsif val >= 4 then
      result &= "IV"
      val -= 4
    elsif val >= 1 then
      result &= "I"
      val -= 1
    else 
      return result
    end if
  end while
end function