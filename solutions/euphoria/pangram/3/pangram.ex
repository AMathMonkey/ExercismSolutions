include std/sequence.e
include std/text.e

public function is_pangram(sequence sentence)
  sequence letters = {}
  sentence = filter(sentence, STDFLTR_ALPHA)
  for i = 1 to length(sentence) do
    letters = add_item(lower(sentence[i]), letters)
  end for
  return length(letters) = 26
end function
