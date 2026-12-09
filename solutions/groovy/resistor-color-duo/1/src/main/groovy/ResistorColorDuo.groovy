class ResistorColorDuo {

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

    static int value(List<String> colorsInput) {
        ordering.indexOf(colorsInput[0]) * 10 + ordering.indexOf(colorsInput[1])
    }
}