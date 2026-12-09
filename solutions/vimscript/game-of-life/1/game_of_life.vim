vim9script

def g:Tick(matrix: list<list<number>>): list<list<number>> 
  var rows = matrix->len()
  var cols = rows > 0 ? matrix[0]->len() : 0
  var result = map(range(rows), (_idx, i) => [0]->repeat(cols))
  for i in range(rows)
    for j in range(cols)
      var count = Count(matrix, i, j, rows, cols)
      if count == 3 || (matrix[i][j] == 1 && count == 2)
        result[i][j] = 1
      endif
    endfor
  endfor
  return result
enddef

def Count(matrix: list<list<number>>, i: number, j: number, rows: number, cols: number): number
  var res = 0
  for [i1, j1] in [
    [i + 1, j + 1],
    [i + 1, j],
    [i + 1, j - 1],
    [i, j + 1],
    [i, j - 1],
    [i - 1, j + 1],
    [i - 1, j],
    [i - 1, j - 1]
  ]
    if i1 >= 0 && i1 < rows && j1 >= 0 && j1 < cols
      res += matrix[i1][j1]
    endif
  endfor
  return res
enddef
