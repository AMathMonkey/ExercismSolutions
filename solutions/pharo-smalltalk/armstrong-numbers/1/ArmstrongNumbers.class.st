Class {
	#name : #ArmstrongNumbers,
	#superclass : #Object,
	#category : #'Exercise@ArmstrongNumbers'
}

ArmstrongNumbers >> isArmstrongNumber: num [
    |digits result|
    digits := num numberOfDigits.
    result := 0.
    1 to: digits do: [:i |
        result := result + ((num digitAt: i base: 10) ** digits)
    ].
    ^ result = num
]