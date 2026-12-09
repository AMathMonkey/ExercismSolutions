object HandshakeCalculator {    
    fun calculateHandshake(number: Int): List<Signal> {
        val result = mutableListOf<Signal>()
        for (i in 0..3) if (number and (1 shl i) > 0) result.add(Signal.values()[i])
        if (number and (1 shl 4) > 0) result.reverse() 
        return result
    }
}
