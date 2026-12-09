class AllYourBase {

    private int value = 0
    
    AllYourBase(inputBase, digits) {
        if (inputBase <= 1) throw new ArithmeticException()
        int place = 1
        digits.reverseEach {
            if (it < 0 || it >= inputBase) throw new ArithmeticException()       
            value += it * place
            place *= inputBase
        }
    }

    def rebase(outputBase) {
        if (outputBase <= 1) throw new ArithmeticException()    
        def digits = []
        int place = 1
        
        while (place <= value) place *= outputBase
        place /= outputBase
        
        int valTemp = value
        while (place > 0) {
            digits << valTemp.intdiv(place)
            valTemp %= place
            place /= outputBase
        }
        digits ?: [0]
    }

}