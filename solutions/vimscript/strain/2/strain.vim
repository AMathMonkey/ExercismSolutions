"
" Given a list and a predicate working on each element, returns a new list
" of those elements satisfying the predicate
"
function! Keep(list, predicate) abort
  let res = []
  for item in a:list
    if a:predicate(item)
      call add(res, item)
    endif
  endfor
  return res
endfunction

"
" Given a list and a predicate working on each element, returns a new list
" of those elements not satisfying the predicate
"
function! Discard(list, predicate) abort
  return Keep(a:list, {x -> !a:predicate(x)})
endfunction
