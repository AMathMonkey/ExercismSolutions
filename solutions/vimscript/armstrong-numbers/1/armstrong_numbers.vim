"
" Tests whether a number is equal to the sum of its digits, 
" each raised to the power of the overall number of digits.
"
function! IsArmstrongNumber(number) abort
  let l:sum = 0
  let l:length = strchars(a:number)
  for l:c in string(a:number)
    let l:sum += float2nr(pow(str2nr(l:c), l:length))
  endfor
  return l:sum == a:number
endfunction
