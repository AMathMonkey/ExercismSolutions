vim9script

def g:IsArmstrongNumber(number: number): number
  var sum = 0
  var s = string(number)
  var length = strchars(s)
  for c in s
    sum += float2nr(pow(str2nr(c), length))
  endfor
  return sum == number ? 1 : 0
enddef
