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

{ #category : #'element access' }
HighScores >> latestScore [
	^ scores last 
]

{ #category : #sorting }
HighScores >> personalBestScores [
	^ scores max
]

{ #category : #sorting }
HighScores >> personalTopThreeScores [
	 ^ ((scores sorted: #yourself descending) takeFirst: 3) asArray
]

{ #category : #accessing }
HighScores >> scores [
	^ scores asArray
]
