module FoodChain (song) where

import Data.List (intercalate)

animals = ["fly", "spider", "bird", "cat", "dog", "goat", "cow", "horse"]

rhymes = 
  [ "I don't know why she swallowed the fly. Perhaps she'll die."
  , "It wriggled and jiggled and tickled inside her."
  , "How absurd to swallow a bird!"
  , "Imagine that, to swallow a cat!"
  , "What a hog, to swallow a dog!"
  , "Just opened her throat and swallowed a goat!"
  , "I don't know how she swallowed a cow!"
  , "She's dead, of course!"
  ]

verse v =
  let 
    firstAnimal = animals !! v
    firstPart =
      [ "I know an old lady who swallowed a " ++ firstAnimal ++ "."
      , rhymes !! v]
    in intercalate "\n" (firstPart ++ secondPart v)

secondPart v
 | v <= 0 || v >= 7 = []
 | otherwise =
   [ let a2 = animals !! (i - 1)
     in "She swallowed the " ++ (animals !! i) ++ " to catch the " ++ (spiderTransform a2) ++ "."
     | i <- [v, v - 1 .. 1]] ++ [rhymes !! 0]

spiderTransform s
 | s == "spider" = s ++ " that wriggled and jiggled and tickled inside her"
 | otherwise = s   

song :: String
song = (intercalate "\n\n" [verse i | i <- [0..7]]) ++ "\n"
