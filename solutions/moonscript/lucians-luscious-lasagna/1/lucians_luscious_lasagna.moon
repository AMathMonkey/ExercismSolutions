expected_minutes_in_oven = () -> 40

remaining_minutes_in_oven = (actual_minutes_in_oven) -> expected_minutes_in_oven! - actual_minutes_in_oven

preparation_time_in_minutes = (number_of_layers) -> number_of_layers * 2

elapsed_time_in_minutes =(number_of_layers, actual_minutes_in_oven) -> actual_minutes_in_oven + preparation_time_in_minutes number_of_layers

{
  :expected_minutes_in_oven,
  :remaining_minutes_in_oven,
  :preparation_time_in_minutes,
  :elapsed_time_in_minutes,
}
