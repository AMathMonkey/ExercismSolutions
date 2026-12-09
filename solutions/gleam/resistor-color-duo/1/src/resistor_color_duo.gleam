import gleam/result

pub type Color {
  Black
  Brown
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
  Grey
  White
}

const all = [Black, Brown, Red, Orange, Yellow, Green, Blue, Violet, Grey, White]

pub fn value(colors: List(Color)) -> Result(Int, Nil) {
  case colors {
    [c1, c2, ..] -> {
      use i1 <- result.try(find_index(c1))
      use i2 <- result.map(find_index(c2))
      i1 * 10 + i2
    }
    _ -> Error(Nil)
  }
}

fn find_index(color: Color) -> Result(Int, Nil) {
  find_index_loop(color, all, 0)
}

fn find_index_loop(color: Color, colors: List(Color), i: Int) -> Result(Int, Nil) {
  case colors {
    [] -> Error(Nil)
    [x, ..] if x == color -> Ok(i)
    [_, ..rest] -> find_index_loop(color, rest, i + 1)
  }
}
