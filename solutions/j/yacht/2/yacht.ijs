require 'general/unittest'

Categories=: ;: (LF;' ') stringreplace {{)n
  ones
  twos
  threes
  fours
  fives
  sixes
  full_house
  four_of_a_kind
  little_straight
  big_straight
  choice
  yacht
}}

sumx =: [:+/=#]
full_house =: +/*(-:&0 0 1 0+.-:&0 1 0 0)@(}:~:}.)@(/:{])
straight =: 30*[-:(/:{])@]
all_equal =: 1=[:#~.
four_of_a_kind =: [: >./ [: (all_equal*4*{.)"1 [: (}:,:}.) /:{]

Funcs =: (1 sumx])`(2 sumx])`(3 sumx])`(4 sumx])`(5 sumx])`(6 sumx])`full_house`four_of_a_kind`(1 2 3 4 5 straight])`(2 3 4 5 6 straight])`(+/)`(50*all_equal)

score =: {{ ((Categories i. <x) { Funcs)`:6 y}}
