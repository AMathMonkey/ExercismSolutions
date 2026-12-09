class ReverseString {

    static reverse(String value) {
        def result = new StringBuilder()
        for (int i = value.length() - 1; i >= 0; --i) result.append(value[i])
        result.toString()
    }

}