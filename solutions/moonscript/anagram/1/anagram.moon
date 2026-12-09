sort = (tbl) ->
  table.sort tbl
  tbl

(subject, candidates) ->
  lower = subject\lower!
  norm = table.concat sort [c for c in lower\gmatch('.')]
  return for cand in *candidates
    c_lower = cand\lower!
    continue if c_lower == lower
    c_norm = table.concat sort [c for c in c_lower\gmatch('.')]
    continue unless c_norm == norm
    cand
