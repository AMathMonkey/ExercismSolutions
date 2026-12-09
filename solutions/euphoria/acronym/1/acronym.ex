include std/sequence.e
include std/text.e
include std/search.e
include std/types.e

constant LETTERS = vlookup(CS_Alphabetic, get_charsets(), 1, 2)

public function acronym(sequence s)
  sequence words = split_any(s, " -", 0, 1)
  sequence result = ""
  for wi = 1 to length(words) do
    sequence word = words[wi]
    for ci = 1 to length(word) do
      if char_test(word[ci], LETTERS) then
        result = append(result, upper(word[ci]))
        exit
      end if
    end for
  end for
  return result
end function
