module Allergies exposing (Allergy(..), isAllergicTo, toList)

import Bitwise

type Allergy
    = Eggs
    | Peanuts
    | Shellfish
    | Strawberries
    | Tomatoes
    | Chocolate
    | Pollen
    | Cats


isAllergicTo : Allergy -> Int -> Bool
isAllergicTo allergy score =
    let n = case allergy of
              Eggs -> 1
              Peanuts -> 2
              Shellfish -> 4
              Strawberries -> 8
              Tomatoes -> 16
              Chocolate -> 32
              Pollen -> 64
              Cats -> 128
    in
    Bitwise.and score n > 0


toList : Int -> List Allergy
toList score =
    List.filter 
      (\a -> isAllergicTo a score)
      [Eggs, Peanuts, Shellfish, Strawberries, Tomatoes, Chocolate, Pollen, Cats]
