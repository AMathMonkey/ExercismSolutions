require 'general/unittest'

GROUPS =: 'AEIOULNRST';'DG';'BCMP'; 'FHVWY';'K';'JX';'QZ'
VALUES =: 1 2 3 4 5 8 10 0

score =: [: +/ [: {&VALUES [: ; [: I. [: e.&>/&GROUPS toupper
