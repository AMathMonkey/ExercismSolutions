class RunLengthEncoding {

    static encode(input) {
        def run = 0
        def prev = null
        def result = new StringBuilder()
        def writeRun = {if (run > 0) result << (run == 1 ? '' : run) << prev}
        input.each {
            if (it == prev) ++run
            else {
                writeRun()
                run = 1
                prev = it
            }
        }
        writeRun()
        result as String
    }

    static decode(input) {
        def numChars = new StringBuilder()
        def result = new StringBuilder()
        input.each {
            if (it.number) numChars << it
            else {
                result << (it * (numChars.number ? numChars as int : 1))
                numChars.length = 0
            }
        }
        result as String
    }
}