Class {
	#name : #IsbnVerifier,
	#superclass : #Object,
	#category : #'Exercise@IsbnVerifier'
}

IsbnVerifier >> isValidIsbn: s [
    |normalized sum|
    normalized := s reject: [:c | c = $-].
    normalized size = 10 ifFalse: [^ false].
    sum := 0.
    10 to: 1 by: -1 do: [:i |
        |c isX|
        c := normalized at: (10 - i + 1).
        isX := c = $X.
        (c isDigit or: [i = 1 and: isX]) ifFalse: [^ false].
        sum := sum + ((isX ifTrue: 10 ifFalse: [c digitValue]) * i)
    ].
    ^ sum isDivisibleBy: 11
]