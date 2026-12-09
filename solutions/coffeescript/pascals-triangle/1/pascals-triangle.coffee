class PascalsTriangle
  rows: (num) ->
    if num > 0
      prev = null
      prev = @nextRow(prev) for i in [1 .. num]
    else []
      
  nextRow: (prev) ->
    if prev?
      (prev[i - 1] ? 0) + (prev[i] ? 0) for i in [0 .. prev.length]  
    else [1]

module.exports = PascalsTriangle
