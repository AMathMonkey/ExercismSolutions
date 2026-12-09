class ArmstrongNumber {

    static isArmstrongNumber(number) {
        def numStr = number.toString()
        def len = numStr.length()
        numStr.collect {it as int ** len}.sum() == number
    }

}