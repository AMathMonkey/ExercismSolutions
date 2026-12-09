Class {
	#name : #MatchingBrackets,
	#superclass : #Object,
	#classInstVars : [
		'mappings'
	],
	#category : #'Exercise@MatchingBrackets'
}

{ #category : #'class initialization' }
MatchingBrackets class >> initialize [ 
	mappings := Dictionary 
		with: $} -> ${ 
		with: $] -> $[ 
		with: $) -> $(
]

{ #category : #accessing }
MatchingBrackets class >> mappings [
	^ mappings
]

{ #category : #computation }
MatchingBrackets >> isPaired: str [
	| stack |
	stack := Stack new.
	str do: [ :c |
		(self class mappings includesKey: c)
			ifTrue: [
				(stack isEmpty or: [
					 stack pop ~= (self class mappings at: c ifAbsent: nil) ])
					ifTrue: [ ^ false ] ]
			ifFalse: [
			(self class mappings includes: c) ifTrue: [ stack push: c ] ] ].
	^ stack isEmpty
]
