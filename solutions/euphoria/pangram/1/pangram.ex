include std/map.e
include std/types.e
include std/text.e

sequence ALPHA = get(new_from_kvpairs(get_charsets()), CS_Alphabetic)

public function is_pangram(sequence sentence)
  map letters = new(26)
  for i = 1 to length(sentence) do
    if char_test(sentence[i], ALPHA) then
      put(letters, lower(sentence[i]), {})
    end if
  end for
  return size(letters) = 26
end function
