class QueenAttack
  constructor: ({@row, @column}) ->
    throw new Error('row not positive') unless @row >= 0
    throw new Error('row not on board') unless @row < 8
    throw new Error('column not positive') unless @column >= 0
    throw new Error('column not on board') unless @column < 8

  canAttack: (otherQueen) -> 
    @row is otherQueen.row or @column is otherQueen.column or 
      Math.abs(@row - otherQueen.row) is Math.abs(@column - otherQueen.column)

module.exports = QueenAttack
