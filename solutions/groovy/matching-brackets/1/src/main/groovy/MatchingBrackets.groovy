class MatchingBrackets {

    static opening = '{[('.toSet()
    static mappings = [
        ']' : '[',
        '}' : '{',
        ')' : '(',
    ]
    
    static isPaired(value) {
        def stack = new LinkedList()
        for (c in value) {
            if (c in opening) stack.add(c)
            else if (c in mappings) {
                if (stack.isEmpty() || stack.removeLast() != mappings[c]) return false
            }
        }
        stack.isEmpty()
    }
}