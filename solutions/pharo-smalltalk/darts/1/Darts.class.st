Class {
	#name : #Darts,
	#superclass : #Object,
	#category : #'Exercise@Darts'
}

Darts >> scoreX: x y: y [
    |dist|
    dist := (x ** 2 + (y ** 2)) sqrt.
    dist <= 1 ifTrue: [^ 10].
    dist <= 5 ifTrue: [^ 5].
    dist <= 10 ifTrue: [^ 1].
    ^ 0
]