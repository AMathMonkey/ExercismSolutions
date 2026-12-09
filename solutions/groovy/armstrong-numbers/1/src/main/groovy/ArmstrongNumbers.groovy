class ArmstrongNumber {

    static isArmstrongNumber(number) {
        def numStr = number.toString()
        def len = numStr.length()
        def sum = 0
        for (c in numStr) sum += (c as int) ** len 
        sum == number
    }

}