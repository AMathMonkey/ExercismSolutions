class AtbashCipher {

    static base = 'a' as char
    static alnum = ~/[A-Za-z0-9]/
    
    static String flipLetter(String c) {
        def code = c as char as int
        Character.isLetter(code) ? (25 - (code - base)) + base as char as String : c
    }

    static String encode(phrase) {
        phrase.toLowerCase()
            .grep(alnum)
            .collate(5)
            .collect{it.collect(this.&flipLetter).join()}
            .join(' ')
    }

    static String decode(phrase) {
        phrase.grep(alnum).collect(this.&flipLetter).join()
    }

}