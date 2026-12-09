class FlattenArray {
    static List flatten(List l) {
        def result = []
        for (i in l) {
            switch (i) {
                case null: continue
                case List: result.addAll(flatten(i)); break
                default: result.add(i)
            }
        }
        result
    }
}
