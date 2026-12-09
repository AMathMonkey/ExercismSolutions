"
" Given a number string, determine whether it's valid per the Luhn formula
"
" Example:
"
" :echo IsValid('055 444 285')
" 1
"
function! IsValid(value) abort
  let value = a:value->split('\zs')->reverse()->join('')
  let digits = 0
  let sum = 0
  let odd = 0
  for c in value
    if c == ' ' | continue | endif
    if c =~ '\d'
      let d = str2nr(c) * (odd ? 2 : 1)
      let sum += d - (d > 9 ? 9 : 0)
      let digits += 1
      let odd = !odd
      continue
    endif
    return 0
  endfor
  return digits > 1 && sum % 10 == 0
endfunction
