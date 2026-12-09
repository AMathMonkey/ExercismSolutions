class Allergies {

    static allergies = [
        'eggs',
        'peanuts',
        'shellfish',
        'strawberries',
        'tomatoes',
        'chocolate',
        'pollen',
        'cats',
    ]
    
    int score
    List list

    Allergies(int score) {
        this.score = score
        list = allergies.withIndex().collectMany{ a, i -> (score & (1 << i)) > 0 ? [a] : [] }
    }

    def list() { list }

    boolean allergicTo(thing) { thing in list }

}