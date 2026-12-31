require 'general/unittest'

selections =: ([: #: [: i. 2^#)(<@#)]

maximum_value =: {{
  sums =. ([: +/@> selections) (y,,:0 0)
  >./ {:"1 (#~(x(-.@<){."1))sums
}}
