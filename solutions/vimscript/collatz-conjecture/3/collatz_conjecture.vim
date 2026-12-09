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
  let res = 0
  let n = a:number
  while n > 1
    if n % 2 == 0
      let n /= 2
    else
      let n = n * 3 + 1
    endif
    let res += 1
  endwhile
  return res
endfunction
