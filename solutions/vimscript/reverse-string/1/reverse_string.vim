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
  for l:c in a:text
    let l:res = l:c .. l:res
  endfor
  return l:res
endfunction
