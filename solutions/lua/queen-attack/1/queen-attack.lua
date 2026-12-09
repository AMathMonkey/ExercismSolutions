return function(pos)
  local row = pos.row
  local col = pos.column
  if row < 0 or row > 7 or col < 0 or col > 7 then
    error("Invalid position")
  end
  return {
    row = row,
    col = col,
    can_attack = function(other)
      return other.row == row or other.col == col or
        math.abs(other.row - row) == math.abs(other.col - col)
    end
  }
end
