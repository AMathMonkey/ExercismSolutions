import gleam/int
import gleam/list
import gleam/result

pub type Error {
  InvalidSquare
}

pub fn square(square: Int) -> Result(Int, Error) {
  case square >= 1 && square <= 64 {
    True -> Ok(int.bitwise_shift_left(1, square - 1))
    False -> Error(InvalidSquare)
  }
}

pub fn total() -> Int {
  let assert Ok(nums) = list.range(1, 64) |> list.try_map(square)
  int.sum(nums)
}
