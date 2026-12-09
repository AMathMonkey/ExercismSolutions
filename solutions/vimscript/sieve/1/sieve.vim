vim9script

def g:Primes(limit: number): list<number>
  var marks = repeat([false], limit + 1)
  for i in range(2, limit)
    if marks[i] || 2 * i > limit | continue | endif
    for j in range(2 * i, limit, i)
      marks[j] = true
    endfor
  endfor
  return filter(range(2, limit), (_idx, i) => !marks[i])
enddef
