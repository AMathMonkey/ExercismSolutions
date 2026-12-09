Class {
    #name : #TwoFer,
    #superclass : #Object,
    #category : #'Exercise@TwoFer'
}

TwoFer >> who: name [
    ^ 'One for ', name, ', one for me.'.
]
    
TwoFer >> who [
    ^ self who: 'you'.
]
