"
" Reverses the passed test
"
" Examples:
"
"   :echo Reverse('Exercism')
"   msicrexE
"
function! Reverse(text) abort
  let res = ''
  for i in range(strchars(a:text) - 1, 0, -1)
    let res ..= strcharpart(a:text, i, 1, 1)
  endfor
  return res
endfunction
