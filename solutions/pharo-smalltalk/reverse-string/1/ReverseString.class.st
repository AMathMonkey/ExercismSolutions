Class {
	#name : #ReverseString,
	#superclass : #Object,
	#category : #'Exercise@ReverseString'
}

ReverseString >> reverseValue: s [
    |len result|
    len := s size.
    len <= 1 ifTrue: [^ s].
    result := String new: len.
    len to: 1 by: -1 do: [:i | result at: (len - i + 1) put: (s at: i)].
    ^ result
]