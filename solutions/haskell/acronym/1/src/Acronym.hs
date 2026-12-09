module Acronym (abbreviate) where
import Data.List.Split (splitOneOf)
import Data.Char (isLetter, toUpper, isUpper)
import Data.Maybe (catMaybes)
import Data.Function ((&))
import Data.List (find)

significantLetters s = if null caps then [find isLetter s] else map Just caps
  where caps = if all isUpper s then [] else filter isUpper s

abbreviate :: String -> String
abbreviate xs = xs & (splitOneOf " -") & (map significantLetters) & concat & catMaybes & (map toUpper)
