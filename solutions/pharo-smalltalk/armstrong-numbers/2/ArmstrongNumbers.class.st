Class {
	#name : #ArmstrongNumbers,
	#superclass : #Object,
	#category : #'Exercise@ArmstrongNumbers'
}

ArmstrongNumbers >> isArmstrongNumber: num [
    |digits|
    digits := num numberOfDigits.
    ^ ((1 to: digits) inject: 0 into: [:acc :i |
        acc + ((num digitAt: i base: 10) ** digits)
    ]) = num.
]