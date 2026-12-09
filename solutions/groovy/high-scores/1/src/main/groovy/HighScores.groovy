class HighScores {

    final List scores

    HighScores(scores) {
        this.scores = scores
    }

    def latest() {scores[-1]}
    
    def personalBest() {scores.max()}
    
    def personalTopThree() {
        def sorted = scores.toSorted{a, b -> b <=> a}
        sorted.size < 3 ? sorted : sorted[0..2]
    }
    
}