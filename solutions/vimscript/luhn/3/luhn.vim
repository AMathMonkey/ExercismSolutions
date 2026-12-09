vim9script
#
# Given a number string, determine whether it's valid per the Luhn formula
#
# Example:
#
# :echo IsValid('055 444 285')
# 1
#
def g:IsValid(value: string): bool
  var digits = 0
  var sum = 0
  var odd = false
  for c in value->split('\zs')->reverse()->join('')
    if c == ' ' | continue | endif
    if c =~ '\d'
      var d = str2nr(c) * (odd ? 2 : 1)
      sum += d - (d > 9 ? 9 : 0)
      digits += 1
      odd = !odd
      continue
    endif
    return 0
  endfor
  return digits > 1 && sum % 10 == 0
enddef
