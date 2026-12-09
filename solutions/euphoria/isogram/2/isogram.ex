include std/sequence.e
include std/text.e

public function isogram(sequence str)
  str = lower(filter(str, STDFLTR_ALPHA))
  return equal(str, remove_dups(str, RD_INPLACE))
end function
