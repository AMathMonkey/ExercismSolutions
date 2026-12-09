"
" Calculate the score of a single dart toss, given the distance
" from the center of the board in the X and Y graph axes.
" The circular dartboard is ten units wide from the center to the edge.
"
" Example:
"
" :echo Darts(0, 0)
" 10
"
" :echo Darts(11, 11)
" 0
"
function! Darts(x, y) abort
  let dist = sqrt(a:x * a:x + a:y * a:y)
  if dist > 10
    return 0
  elseif dist > 5
    return 1
  elseif dist > 1
    return 5
  else
    return 10
  endif
endfunction
