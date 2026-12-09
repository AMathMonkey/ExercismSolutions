vim9script
#
# Given a base-ten number, compute how many 1 bits are present
#
# Examples:
#
#   :echo EggCount(0)
#   0
#
#   :echo EggCount(16)
#   1
#
def g:EggCount(num: number): number
  var res = 0
  var num1 = num
  while num1 > 0
    res += and(num1, 1)
    num1 = num1 >> 1
  endwhile
  return res
enddef
