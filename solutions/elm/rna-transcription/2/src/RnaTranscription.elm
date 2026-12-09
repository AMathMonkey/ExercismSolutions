module RnaTranscription exposing (toRNA)

translate c =
  case c of
    'G' -> Ok 'C'
    'C' -> Ok 'G'
    'T' -> Ok 'A'
    'A' -> Ok 'U'
    _ -> Err "Invalid input"

toRNA : String -> Result String String
toRNA =
  String.toList 
  >> List.foldr (\e acc -> Result.map2 (::) (translate e) acc) (Ok [])
  >> Result.map String.fromList 
