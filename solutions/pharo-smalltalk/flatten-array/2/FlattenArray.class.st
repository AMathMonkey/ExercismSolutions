Class {
	#name : #FlattenArray,
	#superclass : #Object,
	#category : #'Exercise@FlattenArray'
}

FlattenArray >> flattenArray: a [
  ^ Array streamContents: [:stream |
    a do: [:elem |
      elem isInteger ifTrue: [stream nextPut: elem]
      ifFalse: [
          elem isArray ifTrue: [stream nextPutAll: (self flattenArray: elem)]
      ]
    ]
  ]
]