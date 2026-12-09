class SaddlePoints {

    static getSaddlePoints(matrix) {
        def rowMaxes = matrix.collect {it.max()}
        def colMins = matrix.transpose().collect {it.min()}
        def result = []
        matrix.size().times { i ->
            matrix[i].size().times { j ->
                if (matrix[i][j] in {it == rowMaxes[i] && it == colMins[j]}) 
                    result << [i, j]
            }
        }
        result
    }
}