class Yacht {

    private static mappings = [
        ones: 1,
        twos: 2,
        threes: 3,
        fours: 4,
        fives: 5,
        sixes: 6
    ]

    static int score(List<Integer> dice, String category) {
        switch (category) {
            case mappings:
                def val = mappings[category]
                return dice.count(val) * val
            case 'full house': 
                return (dice.toUnique().size() == 2 && dice.count(dice[0]) in [2, 3]) ? dice.sum() : 0
            case 'four of a kind': 
                for (v in dice as Set) {
                    if (dice.count(v) >= 4) return v * 4
                }
                return 0
            case 'little straight': return dice.sort() == [1, 2, 3, 4, 5] ? 30 : 0
            case 'big straight': return dice.sort() == [2, 3, 4, 5, 6] ? 30 : 0
            case 'choice': return dice.sum()
            case 'yacht': return dice.toUnique().size() == 1 ? 50 : 0
        }
    }
}
