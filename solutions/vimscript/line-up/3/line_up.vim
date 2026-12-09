vim9script
#
# Given a customer ame and a ticket number, return a formatted ticket message.
#
# Example:
#
# :echo Format('Maarten', 9)
# Maarten, you are the 9th customer we serve today. Thank you!
#
def g:Format(name: string, number: number): string
  return $'{name}, you are the {number}{GetSuffix(number)} customer we serve today. Thank you!'
enddef

def GetSuffix(number: number): string
  var nMod100 = number % 100
  if nMod100 >= 11 && nMod100 <= 13
    return 'th'
  endif
  var nMod10 = number % 10
  if nMod10 == 1
    return 'st'
  elseif nMod10 == 2
    return 'nd'
  elseif nMod10 == 3
    return 'rd'
  else
    return 'th'
  endif
enddef
