require 'general/unittest'

nextrow=: ((,&0)+(0&,))&.>
pascal=: (0 0$a:)"_ ` (([:nextrow])^:([:<[)&(<,1)) @. *
