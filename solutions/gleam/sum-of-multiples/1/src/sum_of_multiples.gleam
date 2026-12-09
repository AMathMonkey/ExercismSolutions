import gleam/int
import gleam/list
import gleam/set.{type Set}

pub fn sum(factors factors: List(Int), limit limit: Int) -> Int {
  factors 
  |> list.fold(set.new(), fn (acc, f) {
    set.union(acc, get_multiples(f, limit)) 
  })
  |> set.to_list
  |> int.sum
}

fn get_multiples(factor: Int, limit: Int) -> Set(Int) {
  case factor > 0 {
    False -> set.new()
    True -> get_multiples_loop(factor, factor, limit, []) |> set.from_list
  }
}

fn get_multiples_loop(factor: Int, n: Int, limit: Int, acc: List(Int)) -> List(Int) {
  case n >= limit {
    True -> acc
    False -> get_multiples_loop(factor, n + factor, limit, [n, ..acc])
  }
}
