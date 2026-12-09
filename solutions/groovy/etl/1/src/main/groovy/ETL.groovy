class ETL {

    static transform(input) {
        def output = [:]
        input.each { e ->
            def i = e.key as int
            e.value.each {output[it.toLowerCase()] = i}
        }
        output
    }
}