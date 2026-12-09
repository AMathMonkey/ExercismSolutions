Class {
	#name : #ReverseString,
	#superclass : #Object,
	#category : #'Exercise@ReverseString'
}

ReverseString >> reverseValue: s [
    ^ String streamContents: [:stream |
        s size to: 1 by: -1 do: [:i | stream nextPut: (s at: i)]    
    ]
]