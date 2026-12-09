import gleam/int

pub type Position {
  Position(row: Int, column: Int)
}

pub type Error {
  RowTooSmall
  RowTooLarge
  ColumnTooSmall
  ColumnTooLarge
}

pub fn create(queen: Position) -> Result(Nil, Error) {
  case queen {
    Position(row, _) if row < 0 -> Error(RowTooSmall)
    Position(row, _) if row > 7 -> Error(RowTooLarge)
    Position(_, col) if col < 0 -> Error(ColumnTooSmall)
    Position(_, col) if col > 7 -> Error(ColumnTooLarge)
    _ -> Ok(Nil)
  }
}

pub fn can_attack(
  black_queen black_queen: Position,
  white_queen white_queen: Position,
) -> Bool {
  let Position(row1, col1) = black_queen
  let Position(row2, col2) = white_queen
  row1 == row2 || col1 == col2 || int.absolute_value(row1 - row2) == int.absolute_value(col1 - col2)
}
