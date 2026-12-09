Class {
	#name : #Hamming,
	#superclass : #Object,
	#category : #'Exercise@Hamming'
}

Hamming >> distanceStrand1: s1 strand2: s2 [
    |result|
    s1 size = s2 size 
        ifFalse: [
            s1 isEmpty ifTrue: [self error: 'left strand must not be empty'].
            s2 isEmpty ifTrue: [self error: 'right strand must not be empty'].
            self error: 'left and right strands must be of equal length'
        ].
    result := 0.
    1 to: s1 size do: [:i | (s1 at: i) = (s2 at: i) ifFalse: [result := result + 1]].
    ^ result
]