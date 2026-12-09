import gleam/dict.{type Dict}
import gleam/option.{type Option, Some, None}

pub type ScoreBoard = Dict(String, Int)

// Map.updatedWith from Scala, lets you update or remove a mapping
fn update(d: Dict(a, b), key: a, updater: fn(Option(b)) -> Option(b)) -> Dict(a, b) {
  case updater(dict.get(d, key) |> option.from_result) {
    Some(x) -> dict.insert(d, key, x)
    None -> dict.delete(d, key)
  }
}

pub fn create_score_board() -> ScoreBoard {
  dict.from_list([#("The Best Ever", 1_000_000)])
}

pub fn add_player(
  score_board: ScoreBoard,
  player: String,
  score: Int,
) -> ScoreBoard {
  score_board |> dict.insert(player, score)
}

pub fn remove_player(score_board: ScoreBoard, player: String) -> ScoreBoard {
  score_board |> dict.delete(player)
}

pub fn update_score(
  score_board: ScoreBoard,
  player: String,
  points: Int,
) -> ScoreBoard {
  score_board |> update(player, option.map(_, fn(v) {v + points}))
}

pub fn apply_monday_bonus(score_board: ScoreBoard) -> ScoreBoard {
  score_board |> dict.map_values(fn(_, v) {v + 100})
}
