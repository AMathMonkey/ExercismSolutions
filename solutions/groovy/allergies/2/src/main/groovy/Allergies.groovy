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

    Allergies(int score) {
        this.score = score
    }

    def list() { 
        allergies.withIndex().collectMany{ a, i -> (score & (1 << i)) > 0 ? [a] : [] }
    }

    boolean allergicTo(thing) {
        (score & (1 << allergies.indexOf(thing))) > 0
    }

}