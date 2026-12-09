"
" Returns the number of steps to reach 1 for a given number
" using the Collatz Conjecture or 3x+1 problem.
" Throws an error if input is less than 1.
"
" Example:
"
"   :echo Steps(16)
"   4
"
"   :echo Steps(-1)
"   E605: Exception not caught: Only positive integers are allowed
"
function! Steps(number) abort
  if a:number < 1
    throw 'Only positive integers are allowed'
  endif
  let l:res = 0
  let l:n = a:number
  while l:n > 1
    if l:n % 2 == 0
      let l:n = l:n / 2
    else
      let l:n = l:n * 3 + 1
    endif
    let l:res = l:res + 1
  endwhile
  return l:res
endfunction
