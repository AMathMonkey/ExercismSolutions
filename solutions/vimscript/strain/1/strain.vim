"
" Given a list and a predicate working on each element, returns a new list
" of those elements satisfying the predicate
"
function! Keep(list, predicate) abort
  let l:res = []
  for l:item in a:list
    if a:predicate(l:item)
      call add(l:res, l:item)
    endif
  endfor
  return l:res
endfunction

"
" Given a list and a predicate working on each element, returns a new list
" of those elements not satisfying the predicate
"
function! Discard(list, predicate) abort
  return Keep(a:list, {x -> !a:predicate(x)})
endfunction
