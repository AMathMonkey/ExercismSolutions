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
        def (d1, d2, zeros) = colorsInput.collect{ordering.indexOf(it)}
        "${d1 > 0 ? d1 : ''}${d2}${'0'.repeat(zeros)}"
    }

    static String label(List<String> colorsInput) {
        def ohms = ohms(colorsInput)
        def kilo = ohms.endsWith('000')
        (kilo ? ohms.substring(0, ohms.length() - 3) : ohms) + ' ' + (kilo ? 'kilo' : '') + 'ohms'
    }

}