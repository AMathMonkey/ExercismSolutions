require 'general/unittest'

colors=: 'black';'brown';'red';'orange';'yellow';'green';'blue';'violet';'grey';'white'"_

value=: [: ([(+/@:*)($!.0&10 1)@#)(colors'')&i.
