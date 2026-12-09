import gleam/int
import gleam/list

pub fn is_armstrong_number(number: Int) -> Bool {
  let digits = number |> int_to_digits
  let len = digits |> list.length
  number == {
    digits 
    |> list.map(fn(d) { list.repeat(item: d, times: len) |> int.product })
    |> int.sum
  }
}

fn int_to_digits(number: Int) -> List(Int) {
  int_to_digits_loop(number, [])
}

fn int_to_digits_loop(number: Int, acc: List(Int)) -> List(Int) {
  case number > 0 {
    True -> int_to_digits_loop(number / 10, [number % 10, ..acc])
    False -> list.reverse(acc)
  }
}
