require 'general/unittest'

multiples =: [*1+i.@<.@(<:@]%[)
sum =: +/@~.@:;@:((*#[)@[(<@:multiples"0)])
