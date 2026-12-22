require 'general/unittest'

nucleotide_counts=: monad define
  indices =. 'ACGT'=/~y
  dbsig^:(+/((+/|:indices)=0)) 3
  +/indices
)
