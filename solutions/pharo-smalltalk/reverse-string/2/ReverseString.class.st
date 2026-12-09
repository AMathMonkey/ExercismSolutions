Class {
	#name : #ReverseString,
	#superclass : #Object,
	#category : #'Exercise@ReverseString'
}

ReverseString >> reverseValue: s [
    |len result|
    len := s size.
    result := WriteStream on: (String new: len).
    len to: 1 by: -1 do: [:i | result nextPut: (s at: i)].
    ^ result contents
]