Class {
	#name : #HighScores,
	#superclass : #Object,
	#instVars : [
		'scores'
	],
	#classInstVars : [
		'scores'
	],
	#category : #'Exercise@HighScores'
}

{ #category : #adding }
HighScores >> addScores: aCollection [ 
	scores addAll: aCollection
]

{ #category : #initialization }
HighScores >> initialize [
	scores := OrderedCollection new
]

{ #category : #computation }
HighScores >> latestScore [
	^ scores last 
]

{ #category : #computation }
HighScores >> personalBestScores [
	^ scores max
]

{ #category : #computation }
HighScores >> personalTopThreeScores [
	 ^ (scores sorted reversed takeFirst: 3) asArray
]

{ #category : #accessing }
HighScores >> scores [
	^ scores asArray
]
