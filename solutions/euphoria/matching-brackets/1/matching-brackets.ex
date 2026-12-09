include std/sequence.e

constant OPENING = "[{("
constant CLOSING = "]})"

public function isPaired(sequence string) 
  sequence stack = {}
  for i = 1 to length(string) do
    if find(string[i], OPENING) then
      stack = append(stack, mapping(string[i], OPENING, CLOSING))
    elsif find(string[i], CLOSING) then
      if length(stack) = 0 or stack[$] != string[i] then
        return 0
      else
        stack = stack[1 .. $-1]
      end if
    end if
  end for
  return length(stack) = 0
end function
