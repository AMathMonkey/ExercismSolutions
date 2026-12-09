class ETL {

    static transform(input) {
        input.collectEntries {
            def i = it.key as int
            it.value.collectEntries { [it.toLowerCase(), i] }
        }
    }
}