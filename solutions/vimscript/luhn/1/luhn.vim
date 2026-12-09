"
" Given a number string, determine whether it's valid per the Luhn formula
"
" Example:
"
" :echo IsValid('055 444 285')
" 1
"
function! IsValid(value) abort
  let l:value = a:value->split('\zs')->reverse()->join('')
  let l:digits = 0
  let l:sum = 0
  let l:odd = 0
  for l:c in l:value
    if l:c == ' ' | continue | endif
    if l:c =~ '\d'
      let l:d = str2nr(l:c) * (l:odd ? 2 : 1)
      let l:sum += l:d - (l:d > 9 ? 9 : 0)
      let l:digits += 1
      let l:odd = !l:odd
      continue
    endif
    return 0
  endfor
  return l:digits > 1 && l:sum % 10 == 0
endfunction
