module Acronym (abbreviate) where
import Data.List.Split (splitOneOf)
import Data.Char (toUpper, isLetter, isUpper, isLower)
import Data.Maybe (catMaybes, listToMaybe)

significantLetters s 
  | any isUpper letters && any isLower letters = map Just $ filter isUpper letters
  | otherwise = [listToMaybe letters]
    where letters = filter isLetter s

abbreviate :: String -> String
abbreviate = (map toUpper) . catMaybes . concat . (map significantLetters) . (splitOneOf " -")
