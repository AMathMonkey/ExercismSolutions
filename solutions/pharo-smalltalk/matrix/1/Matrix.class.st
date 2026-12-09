Class {
	#name : #Matrix,
	#superclass : #Object,
	#category : #'Exercise@Matrix'
}

{ #category : #'accessing - matrices' }
Matrix >> input: aString atColumn: anInteger [
	| rowStrings |
	rowStrings := Character cr split: aString.
	^ (rowStrings collect: [ :row |
		   ((Character space split: row) at: anInteger) asNumber ]) asArray
]

{ #category : #'accessing - matrices' }
Matrix >> input: aString atRow: anInteger [
	| rowString |
	rowString := (Character cr split: aString) at: anInteger.
	^ ((Character space split: rowString) collect: #asNumber) asArray
]
