module Spiral
  ( spiral
  ) where

import Prelude
import Data.Maybe (fromMaybe)
import Data.List (List(..), modifyAt, updateAt, (!!), fromFoldable)
import Data.List.Lazy (replicate)
import Data.Tuple (Tuple(..), fst, snd)

data Direction
  = Up
  | Right
  | Down
  | Left

advance :: Int -> Int -> Direction -> Tuple Int Int
advance row col dir =
  case dir of
    Up -> Tuple (row - 1) col
    Down -> Tuple (row + 1) col
    Left -> Tuple row (col - 1)
    Right -> Tuple row (col + 1)

rotate :: Direction -> Direction
rotate dir =
  case dir of
    Right -> Down
    Down -> Left
    Left -> Up
    Up -> Right

spiral :: Int -> List (List Int)
spiral size =
  spiral' (fromFoldable (replicate size (fromFoldable (replicate size 0)))) 0 0 Right 1 size

spiral' :: List (List Int) -> Int -> Int -> Direction -> Int -> Int -> List (List Int)
spiral' grid row col dir i size = 
  if i > (size * size) then grid
  else
    let 
      newGrid = fromMaybe Nil (modifyAt row (\r -> fromMaybe Nil (updateAt col i r)) grid)
      a = advance row col dir
      row1 = fst a
      col1 = snd a
    in if (fromMaybe 1 ((fromMaybe Nil (grid !! row1)) !! col1)) /= 0
      then
        let 
          newDir = rotate dir
          a1 = advance row col newDir
        in spiral' newGrid (fst a1) (snd a1) newDir (i + 1) size
      else spiral' newGrid row1 col1 dir (i + 1) size
