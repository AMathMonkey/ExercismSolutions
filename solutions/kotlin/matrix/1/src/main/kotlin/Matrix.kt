class Matrix(private val matrixAsString: String) {

    fun column(colNr: Int): List<Int> =
        matrixAsString.split("\n").map {it.split(" ").filter(String::isNotBlank)[colNr - 1].toInt()}

    fun row(rowNr: Int): List<Int> =
        matrixAsString.split("\n")[rowNr - 1].split(" ").asSequence().filter(String::isNotBlank).map(String::toInt).toList()
}
