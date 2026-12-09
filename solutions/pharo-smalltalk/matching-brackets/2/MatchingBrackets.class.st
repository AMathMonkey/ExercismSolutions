Class {
	#name : #MatchingBrackets,
	#superclass : #Object,
	#classVars : [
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

{ #category : #computation }
MatchingBrackets >> isPaired: str [
	| stack |
	stack := Stack new.
	str do: [ :c |
		(mappings includesKey: c)
			ifTrue: [
				(stack isEmpty or: [
					 stack pop ~= (mappings at: c ifAbsent: nil) ])
					ifTrue: [ ^ false ] ]
			ifFalse: [
			(mappings includes: c) ifTrue: [ stack push: c ] ] ].
	^ stack isEmpty
]
