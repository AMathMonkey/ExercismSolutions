require 'general/unittest'

find_anagrams =: dyad define
  low =. tolower 7 u: x
  norm =. /:~low
  is_anagram =. [: ((norm-:])@/:~*.low-.@-:]) [: tolower (7&u:)
  (#~is_anagram&>)y
)
