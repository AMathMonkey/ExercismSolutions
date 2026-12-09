Class {
	#name : #Minesweeper,
	#superclass : #Object,
	#instVars : [
		'rows',
		'cols',
		'board'
	],
	#category : #'Exercise@Minesweeper'
}

{ #category : #'as yet unclassified' }
Minesweeper >> annotateMinefield: inBoard [
    |result|
    result := inBoard collect: #asOrderedCollection.
    board := inBoard.
    rows := board size.
    cols := (board at: 1 ifAbsent: #()) size.
    1 to: rows do: [ :i |
        1 to: cols do: [ :j |
            $* = ((board at: i) at: j) ifFalse: [
                |mines|
                mines := self countMinesAtI: i j: j.
                mines > 0 ifTrue: [(result at: i) at: j put: mines asCharacterDigit]
            ]
        ]
    ].
    ^ result collect: [:coll | coll joinUsing: '']
]

{ #category : #'as yet unclassified' }
Minesweeper >> countMinesAtI: i j: j [
    |result|
    result := 0.
    #(-1 0 1) do: [ :x |
        #(-1 0 1) do: [ :y |
            $* = ((board at: i + x ifAbsent: #()) at: j + y ifAbsent: nil) ifTrue: [result := result + 1]
        ]
    ].
    ^ result
]
