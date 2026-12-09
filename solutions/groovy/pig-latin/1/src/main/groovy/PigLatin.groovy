class PigLatin {

    static vowels = 'aeiou'.collect()
    static vowelsY = vowels + ['y']
    static vowelsXRYT = vowels + ['xr', 'yt']

    static String translate(String phrase) {
        phrase.split().collect { word ->
            if (vowelsXRYT.find {word.startsWith(it)}) return "${word}ay"
            def consonants = word.startsWith('y') ? 
                "y${word.takeAfter('y').takeWhile {it !in vowelsY}}" :
                word.takeWhile {it !in vowelsY}
            def afterConsonants = word.takeAfter(consonants)
            if (consonants.endsWith('q') && afterConsonants.startsWith('u'))
                return "${afterConsonants.takeAfter('u')}${consonants}uay"
            if (consonants) {
                if (consonants.size() > 1 && consonants.endsWith('y')) 
                    return "${consonants.takeBeforeLast('y')}ay"
                return "${afterConsonants}${consonants}ay"
            }
            throw new RuntimeException('Unreachable state')
        }.join(' ')
    }
}
