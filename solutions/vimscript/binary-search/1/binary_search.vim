"
" Returns the position of an item in a sorted list using a binary search
" Throws an error if item isn't present
" Example:
"
"   :echo Find([4, 8, 12, 16, 23, 28, 32], 23)
"   4
"
"   :echo Find([1, 2, 3], 4)
"   E605: Exception not caught: value not in list
"
function! Find(list, value) abort
  let left = 0
  let right = len(a:list) - 1
  while left <= right
    let middle = left + (right - left) / 2
    if a:list[middle] < a:value
      let left = middle + 1
    elseif a:list[middle] > a:value
      let right = middle - 1
    else
      return middle
    endif
  endwhile
  throw 'value not in list'
endfunction
