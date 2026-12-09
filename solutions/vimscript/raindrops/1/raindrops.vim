"
" Convert a number to a string, the contents of which depend on the number's
" factors.
"
"   - If the number has 3 as a factor, output 'Pling'.
"   - If the number has 5 as a factor, output 'Plang'.
"   - If the number has 7 as a factor, output 'Plong'.
"   - If the number does not have 3, 5, or 7 as a factor, just pass
"     the number's digits straight through.
"
" Example:
"
"   :echo Raindrops(15)
"   PlingPlang
"
let s:mappings = [
\  [3, 'Pling'],
\  [5, 'Plang'],
\  [7, 'Plong'],
\]

function! Raindrops(number) abort
  let l:res = ''
  for [l:n, l:s] in s:mappings
    if a:number % l:n == 0
      let l:res ..= l:s
    endif
  endfor
  if empty(l:res)
    return string(a:number)
  endif
  return l:res
endfunction
