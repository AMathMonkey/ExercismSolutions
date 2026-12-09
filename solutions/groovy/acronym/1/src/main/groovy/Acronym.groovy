class Acronym {

    static String abbreviate(String phrase) {
        phrase.split(/(\s|-)+/).collect{it.find{it =~ /[A-Za-z]/}}.join().toUpperCase()
    }

}