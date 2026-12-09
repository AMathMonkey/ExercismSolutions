fun reverse list =
  let
    fun helper [] result = result
      | helper (e::rest) result = helper rest (e::result)
  in helper list [] end

fun append (list1, list2) =
  let
    fun helper [] result = result
      | helper (e::rest) result = helper rest (e::result)
  in helper (reverse list1) list2 end

fun concat (lists: int list list): int list =
  let 
    fun helper [] result = result
      | helper (li::rest) result = helper rest (append (li, result))
  in helper (reverse lists) [] end

fun foldl (function, initial, list) =
  case list of
    [] => initial
  | e::rest => foldl (function, function (initial, e), rest)

fun length ns = foldl (fn (acc, _) => acc + 1, 0, ns)

fun foldr (function, initial, list) =
  case list of
    [] => initial
  | e::rest => function (e, foldr (function, initial, rest))

fun map (function, list) =
  foldr (fn (e, acc) => (function e)::acc, [], list)

fun filter (function: int -> bool, list: int list): int list =
  foldr (fn (e, acc) => if function e then e::acc else acc, [], list)
