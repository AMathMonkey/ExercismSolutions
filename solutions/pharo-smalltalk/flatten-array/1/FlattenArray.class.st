Class {
	#name : #FlattenArray,
	#superclass : #Object,
	#category : #'Exercise@FlattenArray'
}

FlattenArray >> flattenArray: a [
    |result|
    result := OrderedCollection new.
    a do: [:elem |
      elem isInteger ifTrue: [result add: elem]
      ifFalse: [
          elem isArray ifTrue: [(self flattenArray: elem) do: [:i | result add: i]]
      ]
    ].
    ^ result asArray
]