pub type Error {
  NonPositiveNumber
}

pub fn steps(number: Int) -> Result(Int, Error) {
  case number {
    n if n < 1 -> Error(NonPositiveNumber)
    n -> Ok(do_steps(n, 0))
  }
}

fn do_steps(number: Int, acc: Int) -> Int {
  case number {
    1 -> acc
    n if n % 2 == 0 -> do_steps(n / 2, acc + 1)
    n -> do_steps(3 * n + 1, acc + 1)
  }
}