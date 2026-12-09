Class {
	#name : #Raindrops,
	#superclass : #Object,
    #instVars : ['factors'],
	#category : #'Exercise@Raindrops'
}

Raindrops >> initialize [
    factors := { 3 -> 'Pling' . 5 -> 'Plang' . 7 -> 'Plong' }
]

Raindrops >> convertNumber: n [
    |result|
    result := '' join: (factors select: [:a | n isDivisibleBy: a key] thenCollect: [:a | a value]).
    ^ result isEmpty ifTrue: n printString ifFalse: result
]