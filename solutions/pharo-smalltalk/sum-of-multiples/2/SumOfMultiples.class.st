Class {
	#name : #SumOfMultiples,
	#superclass : #Object,
	#category : #'Exercise@SumOfMultiples'
}

{ #category : #computation }
SumOfMultiples >> sumFactors: nums limit: limit [
	| factors |
	factors := Set new.
	nums select: #strictlyPositive thenDo: [ :num |
		factors addAll: (num to: limit - 1 by: num) ].
	^ factors sumNumbers
]
