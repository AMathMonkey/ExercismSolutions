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
  let l:res = 0
  let l:num = a:num
  while l:num > 0
    let l:res += and(l:num, 1)
    let l:num = l:num >> 1
  endwhile
  return l:res
endfunction
