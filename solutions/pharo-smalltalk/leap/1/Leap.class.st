Class {
	#name : #Leap,
	#superclass : #Object,
	#category : #'Exercise@Leap'
}

Leap >> leapYear: year [
    ^ (year rem: 4) = 0 and: ((year rem: 100) ~= 0 or: ((year rem: 400) = 0))
]