require 'general/unittest'

ALLERGENS=: 'eggs';'peanuts';'shellfish';'strawberries';'tomatoes';'chocolate';'pollen';'cats'

allergic_to=: <@[ e. list@]
list =: [: #&ALLERGENS [: |. (8#2)&#:
