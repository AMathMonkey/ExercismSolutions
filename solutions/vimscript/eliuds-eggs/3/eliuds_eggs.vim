"
" Given a base-ten number, compute how many 1 bits are present
"
" Examples:
"
"   :echo EggCount(0)
"   0
"
"   :echo EggCount(16)
"   1
"
function! EggCount(num) abort
  let res = 0
  let num = a:num
  while num > 0
    let res += and(num, 1)
    let num = num >> 1
  endwhile
  return res
endfunction
