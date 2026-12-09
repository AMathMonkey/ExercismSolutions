import gleam/list
import gleam/set.{type Set}

pub fn primes_up_to(upper_bound: Int) -> List(Int) {
  let marked = get_marked(2, set.new(), upper_bound)
  find_unmarked(2, upper_bound, marked, [])
}

fn get_marked(n: Int, acc: Set(Int), upper_bound: Int) -> Set(Int) {
  case n <= upper_bound {
    False -> acc
    True -> {
      case set.contains(acc, n) {
        True -> get_marked(n + 1, acc, upper_bound)
        False -> get_marked(n + 1, mark_multiples(n * 2, n, acc, upper_bound), upper_bound)
      }
    }
  }
}

fn mark_multiples(i: Int, n: Int, acc: Set(Int), upper_bound: Int) -> Set(Int) {
  case i <= upper_bound {
    False -> acc
    True -> mark_multiples(i + n, n, set.insert(acc, i), upper_bound)
  }
}

fn find_unmarked(n: Int, upper_bound: Int, marked: Set(Int), acc: List(Int)) -> List(Int) {
  case n <= upper_bound {
    False -> list.reverse(acc)
    True -> find_unmarked(n + 1, upper_bound, marked, case set.contains(marked, n) {
      True -> acc
      False -> [n, ..acc]
    })
  }
}
