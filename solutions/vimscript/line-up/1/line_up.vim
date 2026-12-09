"
" Given a customer ame and a ticket number, return a formatted ticket message.
"
" Example:
"
" :echo Format('Maarten', 9)
" Maarten, you are the 9th customer we serve today. Thank you!
"
function! Format(name, number) abort
  return $'{a:name}, you are the {a:number}{s:getSuffix(a:number)} customer we serve today. Thank you!'
endfunction

function! s:getSuffix(number) abort
  let l:nMod100 = a:number % 100
  if l:nMod100 >= 11 && l:nMod100 <= 13
    return 'th'
  endif
  let l:nMod10 = a:number % 10
  if l:nMod10 == 1
    return 'st'
  elseif l:nMod10 == 2
    return 'nd'
  elseif l:nMod10 == 3
    return 'rd'
  else
    return 'th'
  endif
endfunction
