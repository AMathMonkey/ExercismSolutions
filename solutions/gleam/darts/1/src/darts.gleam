import gleam/float
import gleam/result

pub fn score(x: Float, y: Float) -> Int {
  let assert Ok(dist) = float.square_root(x *. x +. y *. y)
  case dist {
    x if x >. 10.0 -> 0
    x if x >. 5.0 -> 1
    x if x >. 1.0 -> 5
    _ -> 10
  }
}
