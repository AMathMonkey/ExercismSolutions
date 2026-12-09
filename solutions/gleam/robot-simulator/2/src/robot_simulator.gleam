import gleam/string

pub type Robot {
  Robot(direction: Direction, position: Position)
}

pub type Direction {
  North
  East
  South
  West
}

pub type Position {
  Position(x: Int, y: Int)
}

pub fn create(direction: Direction, position: Position) -> Robot {
  Robot(direction, position)
}

pub fn move(
  direction: Direction,
  position: Position,
  instructions: String,
) -> Robot {
  let rest = string.drop_left(from: instructions, up_to: 1)
  case string.first(instructions) {
    Error(_) -> create(direction, position)
    Ok(c) -> case c {
      "L" | "R" -> move(turn(direction, c), position, rest)
      _ -> move(direction, advance(direction, position), rest)
    }
  }
}

fn turn(direction: Direction, way: String) -> Direction {
  case direction {
    North -> case way {
      "R" -> East
      _ -> West
    }
    East -> case way {
      "R" -> South
      _ -> North
    }
    South -> case way {
      "R" -> West
      _ -> East
    }
    _ -> case way {
      "R" -> North
      _ -> South
    }
  }
}

fn advance(direction: Direction, position: Position) -> Position {
  let Position(x, y) = position
  case direction {
    North -> Position(x, y + 1)
    East -> Position(x + 1, y)
    South -> Position(x, y - 1)
    _ -> Position(x - 1, y)
  }
}
