class Anagram {

    String subject
    String sorted

    Anagram(String subject) {
        this.subject = subject.toLowerCase()
        sorted = this.subject.toList().sort().join()
    }

    private boolean isAnagram(String word) {
        def lc = word.toLowerCase()
        subject != lc && sorted == lc.toList().sort().join()
    }

    def find(candidates) {
        candidates.findAll(this.&isAnagram)
    }
}