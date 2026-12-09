class Raindrops {

    static def mappings = [3: 'Pling', 5: 'Plang', 7: 'Plong'] as LinkedHashMap

    def convert(num) {
        mappings.collect{num % it.key == 0 ? it.value : ''}.join() ?: num.toString()
    }

}
