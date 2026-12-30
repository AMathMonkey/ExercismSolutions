require 'general/unittest'

DIGITS =: (10{.('0'i.~])}.])a.

isvalid =: monad define
  filtered =. (#~('-'~:])) y
  if. 10 ~: #filtered do. 0 return. end.
  parsed =. DIGITS i. filtered
  if. +/ (#DIGITS) = }:parsed do. 0 return. end.
  if. 10 = {: parsed do.
    if. 'X' = {: filtered do.
      parsed =. 10 ,~ }: parsed
    else. 0 return. end.
  end.
  0 = 11 | +/ parsed * |. 1 + i. 10
)
