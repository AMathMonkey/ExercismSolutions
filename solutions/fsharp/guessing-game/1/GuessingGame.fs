module GuessingGame

let reply: int -> string = function
| 42 -> "Correct"
| i when i < 41 -> "Too low"
| i when i > 43 -> "Too high"
| _ -> "So close"
