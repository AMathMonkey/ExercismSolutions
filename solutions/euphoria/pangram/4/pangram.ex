include std/sequence.e
include std/text.e

public function is_pangram(sequence sentence)
  return 26 = length(remove_dups(filter(lower(sentence), STDFLTR_ALPHA), RD_INPLACE))
end function
