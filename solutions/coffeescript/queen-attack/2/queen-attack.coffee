class QueenAttack
  constructor: ({@row, @column}) ->
    for v in ['row', 'column']
      throw new Error("#{v} not positive") unless @[v] >= 0
      throw new Error("#{v} not on board") unless @[v] < 8

  canAttack: (otherQueen) -> 
    @row is otherQueen.row or @column is otherQueen.column or 
      Math.abs(@row - otherQueen.row) is Math.abs(@column - otherQueen.column)

module.exports = QueenAttack
