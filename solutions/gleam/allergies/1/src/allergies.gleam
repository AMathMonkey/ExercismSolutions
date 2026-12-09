import gleam/int
import gleam/list

pub type Allergen {
  Eggs
  Peanuts
  Shellfish
  Strawberries
  Tomatoes
  Chocolate
  Pollen
  Cats
}

const all = [Eggs, Peanuts, Shellfish, Strawberries, Tomatoes, Chocolate, Pollen, Cats]

pub fn allergic_to(allergen: Allergen, score: Int) -> Bool {
  list(score) |> list.contains(allergen)
}

pub fn list(score: Int) -> List(Allergen) {
  list.index_fold(all, [], fn (acc, a, i) {
    case int.bitwise_and(score, int.bitwise_shift_left(1, i)) > 0 {
      True -> [a, ..acc]
      False -> acc
    }
  })
  |> list.reverse
}
