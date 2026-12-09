class Matrix {
    private int[][] rows
    
    Matrix(String asString) {
        rows = asString.split('\n').collect {it.split(' ').collect {it as int}}
    }

    int[] row(int rowNumber) {
        rows[rowNumber]
    }

    int[] column(int columnNumber) {
        rows.collect {it[columnNumber]}
    }
}
