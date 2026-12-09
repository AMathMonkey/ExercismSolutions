import gleam/int

pub fn egg_count(number: Int) -> Int {
  case number {
    x if x <= 0 -> 0
    x -> int.bitwise_and(x, 1) + egg_count(int.bitwise_shift_right(x, 1))
  }
}
