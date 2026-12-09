
class Matrix {

    private int[][] matrix;

    Matrix(String matrixAsString) {
        String[] rows = matrixAsString.split("\n");
        for (int i = 0; i < rows.length; ++i) {
            String[] rowStrs = rows[i].split(" ");
            if (i == 0) matrix = new int[rows.length][rowStrs.length];
            for (int j = 0; j < rowStrs.length; ++j) {
                matrix[i][j] = Integer.parseInt(rowStrs[j]);
            }
        }
    }

    int[] getRow(int rowNumber) {
        return matrix[rowNumber - 1];
    }

    int[] getColumn(int columnNumber) {
        int[] result = new int[matrix.length];
        for (int i = 0; i < result.length; ++i) {
            result[i] = matrix[i][columnNumber - 1];
        }
        return result;
    }
}
