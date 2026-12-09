class ResistorColorTrio {

     static ordering = [
        'black',
        'brown',
        'red',
        'orange',
        'yellow',
        'green',
        'blue',
        'violet',
        'grey',
        'white',
    ]

    static prefixes = [
        [9, 'giga'],
        [6, 'mega'],
        [3, 'kilo'],
    ]

    static getUnitPrefix(n) {
        def log10 = Math.log10(n)
        def (mag, prefix) = prefixes.find { log10 >= it[0] } ?: [0, '']
        [n / 10g ** mag, prefix]
    }

    static String label(List<String> colorsInput) {
        def (d1, d2, zeros) = colorsInput.collect(ordering.&indexOf)
        def (n, prefix) = getUnitPrefix((d1 * 10 + d2) * 10g ** zeros)
        "$n ${prefix}ohm${n != 1 ? 's' : ''}"
    }

}
