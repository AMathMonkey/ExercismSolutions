module SecretHandshake (handshake) where

import Data.Bits (testBit)
import Data.Maybe (catMaybes)

handshake :: Int -> [String]
handshake n = (if testBit n 4 then reverse else id) result
  where 
    result = catMaybes
      [ if testBit n 0 then Just "wink" else Nothing
      , if testBit n 1 then Just "double blink" else Nothing
      , if testBit n 2 then Just "close your eyes" else Nothing
      , if testBit n 3 then Just "jump" else Nothing] 
