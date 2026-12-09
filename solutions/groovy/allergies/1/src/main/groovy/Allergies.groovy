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
        (0..7).collectMany{ (score & (1 << it)) > 0 ? [allergies[it]] : [] }
    }

    boolean allergicTo(thing) {
        (score & (1 << allergies.indexOf(thing))) > 0
    }

}