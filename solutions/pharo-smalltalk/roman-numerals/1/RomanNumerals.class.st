Class {
	#name : #RomanNumerals,
	#superclass : #Object,
    #classVariables : ['Lookup'],
	#category : #'Exercise@RomanNumerals'
}

RomanNumerals class >> initialize [
    Lookup := {
        1000 -> 'M' .
        900 -> 'CM' .
        500 -> 'D' .
        400 -> 'CD' .
        100 -> 'C' .
        90 -> 'XC' .
        50 -> 'L' .
        40 -> 'XL' .
        10 -> 'X' .
        9 -> 'IX' .
        5 -> 'V' .
        4 -> 'IV' .
        1 -> 'I' 
    } asOrderedDictionary
]

RomanNumerals >> romanNumber: n [
	|n1|
	n1 := n.
	^ String streamContents: [ :stream |
			[n1 > 0] whileTrue: [
				|pair|
				pair := Lookup associations detect: [:a | n1 >= a key].
				stream nextPutAll: pair value.
				n1 := n1 - pair key.
			]
    ]
]