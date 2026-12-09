class Pangram {

    static boolean isPangram(String sentence) {
        sentence.toLowerCase().grep{Character.isAlphabetic(it as char as int)}.toSet().size() == 26
    }

}