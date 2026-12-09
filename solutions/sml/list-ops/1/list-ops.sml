fun reverse (list: int list): int list =
  let
    fun helper [] result = result
      | helper (e::rest) result = helper rest (e::result)
  in helper list [] end

fun append (list1: int list, list2: int list): int list =
  let
    fun helper [] result = result
      | helper (e::rest) result = helper rest (e::result)
  in helper (reverse list1) list2 end

fun concat (lists: int list list): int list =
  let 
    fun helper [] result = result
      | helper (li::rest) result = helper rest (append (reverse li, result))
  in reverse (helper lists []) end

fun filter (function: int -> bool, list: int list): int list =
  let
    fun helper [] result = reverse result
      | helper (e::rest) result = helper rest (if (function e) then e::result else result)
  in helper list [] end

fun map (function: int -> int, list: int list): int list =
  let
    fun helper [] result = reverse result
      | helper (e::rest) result = helper rest ((function e)::result)
  in helper list [] end

fun length (ns: int list): int =
  let 
    fun helper [] result = result
      | helper (_::rest) result = helper rest (result + 1) 
  in helper ns 0 end

fun foldl (function: int * int -> int, initial: int, list: int list): int =
  case list of
    [] => initial
  | (e::rest) => foldl(function, function(initial, e), rest)

fun foldr (function: int * int -> int, initial: int, list: int list): int =
  case list of
    [] => initial
  | (e::rest) => function(e, foldr(function, initial, rest))
