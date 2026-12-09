include std/map.e
include std/sequence.e
include std/text.e

public function is_pangram(sequence sentence)
  map letters = new(26)
  sentence = filter(sentence, STDFLTR_ALPHA)
  for i = 1 to length(sentence) do
    put(letters, lower(sentence[i]), {})
  end for
  return size(letters) = 26
end function
