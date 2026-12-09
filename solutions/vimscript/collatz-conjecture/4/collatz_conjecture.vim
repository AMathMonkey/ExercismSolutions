vim9script
#
# Returns the number of steps to reach 1 for a given number
# using the Collatz Conjecture or 3x+1 problem.
# Throws an error if input is less than 1.
#
# Example:
#
#   :echo Steps(16)
#   4
#
#   :echo Steps(-1)
#   E605: Exception not caught: Only positive integers are allowed
#
def g:Steps(n: number): number
  if n < 1
    throw 'Only positive integers are allowed'
  endif
  var res = 0
  var n1 = n
  while n1 > 1
    if n1 % 2 == 0
      n1 /= 2
    else
      n1 = n1 * 3 + 1
    endif
    res += 1
  endwhile
  return res
enddef
