const cook_time_minutes = 40
const minutes_per_layer = 2

pub fn expected_minutes_in_oven() -> Int {
  cook_time_minutes
}

pub fn remaining_minutes_in_oven(minutes: Int) -> Int {
  expected_minutes_in_oven() - minutes
}

pub fn preparation_time_in_minutes(layers: Int) -> Int {
  layers * minutes_per_layer
}

pub fn total_time_in_minutes(layers: Int, time_so_far: Int) -> Int {
  preparation_time_in_minutes(layers) + time_so_far
}

pub fn alarm() -> String {
  "Ding!"
}
