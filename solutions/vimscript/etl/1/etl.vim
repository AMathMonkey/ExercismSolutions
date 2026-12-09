"
" We are going to do the Transform step of an Extract-Transform-Load.
"
" Example:
"
"   :echo Transform({'1': ['A', 'B'], '2': ['C']})
"   {'a': 1, 'b': 1, 'c': 2}
"

function! Transform(scores) abort
  let l:result = {}
  for [l:score, l:letters] in items(a:scores)
    let l:score = str2nr(l:score)
    for l:letter in l:letters
      let l:result[tolower(l:letter)] = l:score
    endfor
  endfor
  return l:result
endfunction
