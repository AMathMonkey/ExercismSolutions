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

    static String ohms(List<String> colorsInput) {
        def d1 = ordering.indexOf(colorsInput[0])
        def d2 = ordering.indexOf(colorsInput[1])
        def zeros = ordering.indexOf(colorsInput[2])
        (d1 > 0 ? d1.toString() : '') +
            d2.toString() +
            '0'.repeat(zeros)
    }

    static String label(List<String> colorsInput) {
        def o = ohms(colorsInput)
        def kilo = o.endsWith('000')
        (kilo ? o.substring(0, o.length() - 3) : o) + ' ' + (kilo ? 'kilo' : '') + 'ohms'
    }

}