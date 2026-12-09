class Series {

    static slices(series, sliceLength) {
        if (series.empty || sliceLength !in 1..series.size())
            throw new ArithmeticException()
        series.toList().collate(sliceLength, 1, false).collect {it.join()}
    }
}