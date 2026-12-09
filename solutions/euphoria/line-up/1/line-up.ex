include std/math.e
include std/text.e

function ordinal(integer number)
  integer nMod100 = mod(number, 100)
  if nMod100 >= 11 and nMod100 <= 13 then
    return "th"
  else
    integer nMod10 = mod(number, 10)
    switch nMod10 do
      case 1 then return "st"
      case 2 then return "nd"
      case 3 then return "rd"
      case else return "th"
    end switch
  end if
end function

public function format(sequence person, integer number) 
  return person & ", you are the " & sprint(number) & ordinal(number) & " customer we serve today. Thank you!"
end function
