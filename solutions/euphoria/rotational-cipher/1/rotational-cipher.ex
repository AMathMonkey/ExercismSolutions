include std/search.e
include std/types.e

constant CHARSETS = get_charsets()
constant LETTERS = vlookup(CS_Alphabetic, CHARSETS, 1, 2)
constant UPPER = vlookup(CS_Uppercase, CHARSETS, 1, 2)

public function rotateEncode(sequence text, atom shiftKey)
  for i = 1 to length(text) do
    if char_test(text[i], LETTERS) then
      integer base = 'a'
      if char_test(text[i], UPPER) then base = 'A' end if
      text[i] = remainder(text[i] - base + shiftKey, 26) + base
    end if
  end for
  return text
end function
