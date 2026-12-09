Class {
	#name : #Allergies,
	#superclass : #Object,
    #instVars : ['allergyList'],
	#category : #'Exercise@Allergies'
}

Allergies >> initialize [
    allergyList := #('eggs' 'peanuts' 'shellfish' 'strawberries' 'tomatoes' 'chocolate' 'pollen' 'cats')
]

Allergies >> allergyListForScore: s [
    ^ (1 to: allergyList size) 
        select: [:i | (s bitAt: i) = 1]
        thenCollect: [:i | allergyList at: i]
]

Allergies >> allergicToItem: a forScore: s [
    ^ (s bitAt: (allergyList indexOf: a)) = 1
]