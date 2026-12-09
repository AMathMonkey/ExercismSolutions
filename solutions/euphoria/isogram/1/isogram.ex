include std/map.e
include std/sequence.e
include std/text.e

public function isogram(sequence str)
  str = filter(str, STDFLTR_ALPHA)
  map letters = new()
  for i = 1 to length(str) do
    integer letter = lower(str[i])
    if has(letters, letter) then
      return 0
    end if
    put(letters, letter, {})
  end for
  return 1
end function
