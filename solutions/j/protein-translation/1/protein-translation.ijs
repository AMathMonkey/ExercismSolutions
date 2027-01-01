require 'general/unittest'

ACIDS =: 'Methionine';'Phenylalanine';'Leucine';'Serine';'Tyrosine';'Cysteine';'Tryptophan';'STOP'

CODONS =: (<<'AUG'),(<'UUU';'UUC'),(<'UUA';'UUG'),(<'UCU';'UCC';'UCA';'UCG'),(<'UAU';'UAC'),(<'UGU';'UGC'),(<<'UGG'),(<'UAA';'UAG';'UGA')

proteins      =: monad define
  doFold =. (] F:. (([ (_2&Z:)@('STOP'-:;))@(ACIDS{~])@>@[)) :: [
  , '' doFold <@I. |: (_3<\y) e."1 >CODONS
)
