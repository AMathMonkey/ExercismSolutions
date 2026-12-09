import gleam/list
import gleam/pair
import gleam/result

pub type Error {
  InvalidBase(Int)
  InvalidDigit(Int)
}

pub fn rebase(
  digits digits: List(Int),
  input_base input_base: Int,
  output_base output_base: Int,
) -> Result(List(Int), Error) {
  use _ <- result.try(validate_base(input_base))
  use _ <- result.try(validate_base(output_base))
  use base10 <- result.map(to_base10(digits, input_base))
  to_base_n(base10, output_base)
}

fn to_base10(digits: List(Int), input_base: Int) -> Result(Int, Error) {
  use res <- result.map(
    digits 
    |> list.reverse 
    |> list.try_fold(#(0, 1), fn (acc, d) {
      let #(sum, base) = acc
      case d >= 0 && d < input_base {
        True -> Ok(#(sum + d * base, base * input_base))
        False -> Error(InvalidDigit(d))
      }
    })
  )
  res |> pair.first
}

fn to_base_n(base10: Int, output_base: Int) -> List(Int) {
  to_base_n_loop([], base10, output_base)
}

fn to_base_n_loop(res: List(Int), base10: Int, output_base: Int) -> List(Int) {
  case base10 > 0, res {
    True, _ -> to_base_n_loop([base10 % output_base, ..res], base10 / output_base, output_base)
    False, [] -> [0]
    False, _ -> res
  }
}

fn validate_base(base: Int) -> Result(Nil, Error) {
  case base > 1 {
    True -> Ok(Nil)
    False -> Error(InvalidBase(base))
  }
}
