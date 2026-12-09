Class {
	#name : #GradeSchool,
	#superclass : #Object,
	#instVars : [
		'roster'
	],
	#category : #'Exercise@GradeSchool'
}

{ #category : #adding }
GradeSchool >> addStudents: students [
	students do: [ :student |
		(roster at: student second ifAbsentPut: [ SortedCollection new ])
			add: student first ]
]

{ #category : #'accessing - array' }
GradeSchool >> desiredGrade: grade [
	^ (roster at: grade ifAbsent: #(  )) asArray
]

{ #category : #initialization }
GradeSchool >> initialize [
	roster := Dictionary new
]

{ #category : #'accessing - array' }
GradeSchool >> roster [
	| result |
	result := OrderedCollection new.
	roster keys sorted do: [ :grade | result addAll: (roster at: grade) ].
	^ result asArray
]
