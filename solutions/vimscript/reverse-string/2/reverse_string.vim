"
" Reverses the passed test
"
" Examples:
"
"   :echo Reverse('Exercism')
"   msicrexE
"
function! Reverse(text) abort
  let l:res = ''
  for l:i in range(strchars(a:text) - 1, 0, -1)
    let l:res ..= strcharpart(a:text, l:i, 1, 1)
  endfor
  return l:res
endfunction
