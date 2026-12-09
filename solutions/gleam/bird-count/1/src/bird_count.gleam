pub fn today(days: List(Int)) -> Int {
  case days {
    [c, ..] -> c
    _ -> 0
  }
}

pub fn increment_day_count(days: List(Int)) -> List(Int) {
  case days {
    [c, ..rest] -> [c + 1, ..rest]
    _ -> [1]
  }
}

pub fn has_day_without_birds(days: List(Int)) -> Bool {
  case days {
    [0, ..] -> True
    [_, ..rest] -> has_day_without_birds(rest)
    _ -> False
  }
}

pub fn total(days: List(Int)) -> Int {
  case days {
    [d, ..rest] -> d + total(rest)
    _ -> 0
  }
}

pub fn busy_days(days: List(Int)) -> Int {
  case days {
    [d, ..rest] if d >= 5 -> 1 + busy_days(rest)
    [_, ..rest] -> busy_days(rest)
    _ -> 0
  }
}
