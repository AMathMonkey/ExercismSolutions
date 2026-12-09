vim9script
#
# Reverses the passed test
#
# Examples:
#
#   :echo Reverse('Exercism')
#   msicrexE
#
def g:Reverse(text: string): string
  var res = ''
  for i in range(strchars(text) - 1, 0, -1)
    res ..= strcharpart(text, i, 1, 1)
  endfor
  return res
enddef
