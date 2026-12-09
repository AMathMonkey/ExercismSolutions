import gleam/set.{type Set}
import gleam/list
import gleam/string

pub fn new_collection(card: String) -> Set(String) {
  set.from_list([card])
}

pub fn add_card(collection: Set(String), card: String) -> #(Bool, Set(String)) {
  #(set.contains(collection, card), set.insert(collection, card))
}

pub fn trade_card(
  my_card: String,
  their_card: String,
  collection: Set(String),
) -> #(Bool, Set(String)) {
  let worthwhile = set.contains(collection, my_card) && !set.contains(collection, their_card)
  #(worthwhile, collection |> set.delete(my_card) |> set.insert(their_card))
}

pub fn boring_cards(collections: List(Set(String))) -> List(String) {
  case collections {
    [] -> []
    [head, ..tail] -> list.fold(tail, head, set.intersection) |> set.to_list |> list.sort(string.compare)
  }
}

pub fn total_cards(collections: List(Set(String))) -> Int {
  case collections {
    [] -> 0
    [head, ..tail] -> list.fold(tail, head, set.union) |> set.size
  }
}

pub fn shiny_cards(collection: Set(String)) -> Set(String) {
  set.filter(collection, fn(card) {
    case card {
      "Shiny " <> _ -> True
      _ -> False
    }
  })
}
