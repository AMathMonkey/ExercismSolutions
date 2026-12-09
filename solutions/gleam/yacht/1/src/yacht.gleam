import gleam/int
import gleam/list

pub type Category {
  Ones
  Twos
  Threes
  Fours
  Fives
  Sixes
  FullHouse
  FourOfAKind
  LittleStraight
  BigStraight
  Choice
  Yacht
}

pub fn score(category: Category, dice: List(Int)) -> Int {
  case category {
    Ones -> sum_matching(dice, 1)
    Twos -> sum_matching(dice, 2)
    Threes -> sum_matching(dice, 3)
    Fours -> sum_matching(dice, 4)
    Fives -> sum_matching(dice, 5)
    Sixes -> sum_matching(dice, 6)
    Choice -> int.sum(dice)
    Yacht -> case list.unique(dice) {
      [_] -> 50
      _ -> 0
    }
    LittleStraight -> case list.sort(dice, int.compare) {
      [1, 2, 3, 4, 5] -> 30
      _ -> 0
    }
    BigStraight -> case list.sort(dice, int.compare) {
      [2, 3, 4, 5, 6] -> 30
      _ -> 0
    }
    FullHouse -> case list.sort(dice, int.compare) {
      [a, b, c, _, e] if a == b && b != c && c == e -> int.sum(dice)
      [a, _, c, d, e] if a == c && c != d && d == e -> int.sum(dice)
      _ -> 0
    }
    FourOfAKind -> case list.sort(dice, int.compare) {
      [a, b, c, d, _] if a == b && b == c && c == d -> a + b + c + d
      [_, a, b, c, d] if a == b && b == c && c == d -> a + b + c + d
      _ -> 0
    }
  }
}

fn sum_matching(dice: List(Int), n: Int) {
  dice |> list.filter(fn(d) { d == n }) |> int.sum
}
