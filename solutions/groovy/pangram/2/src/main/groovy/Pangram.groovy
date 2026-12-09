class Pangram {

    static boolean isPangram(String sentence) {
        sentence.toLowerCase().chars().filter(Character.&isAlphabetic).distinct().count() == 26
    }

}