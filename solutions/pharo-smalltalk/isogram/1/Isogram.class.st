Class {
	#name : #Isogram,
	#superclass : #Object,
	#category : #'Exercise@Isogram'
}

Isogram >> isIsogramPhrase: phrase [
    |set|
    set := Set new. 
    phrase asLowercase do: [:c | 
        c isLetter ifTrue: [
            (set includes: c) ifTrue: [^ false]. 
            set add: c
        ]
    ].
    ^ true
]