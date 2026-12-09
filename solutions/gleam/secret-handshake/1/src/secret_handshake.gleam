import gleam/int
import gleam/list

pub type Command {
  Wink
  DoubleBlink
  CloseYourEyes
  Jump
}

pub fn commands(encoded_message: Int) -> List(Command) {
  let res = [Wink, DoubleBlink, CloseYourEyes, Jump]
    |> list.index_fold([], fn (acc, c, i) {
      case int.bitwise_and(encoded_message, int.bitwise_shift_left(1, i)) > 0 {
        True -> [c, ..acc]
        False -> acc
      }
    })
  case int.bitwise_and(encoded_message, int.bitwise_shift_left(1, 4)) > 0 {
    True -> res
    False -> list.reverse(res)
  }
}
