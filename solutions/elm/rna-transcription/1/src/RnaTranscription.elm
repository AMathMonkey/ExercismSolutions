module RnaTranscription exposing (toRNA)


toRNA : String -> Result String String
toRNA dna =
  let mapped = String.map (\c -> case c of
        'G' -> 'C'
        'C' -> 'G'
        'T' -> 'A'
        'A' -> 'U'
        _ -> 'X') dna in
  if String.any ((==) 'X') mapped then Err("Invalid input") else Ok(mapped) 
