require 'general/unittest'

cocurrent 'character'

ABILITIES =: 'STRENGTH DEXTERITY CONSTITUTION INTELLIGENCE WISDOM CHARISMA HITPOINTS'
ability   =: (+/ }. /:~ 1 + ? 4 # 6)"_
modifier  =: [: <. 2%~10-~]

create=: monad define
  for_item. }: ;: ABILITIES do.
    (item) =: ability''
  end.
  HITPOINTS =: 10 + modifier CONSTITUTION
)

destroy=: monad define
  codestroy''
)
