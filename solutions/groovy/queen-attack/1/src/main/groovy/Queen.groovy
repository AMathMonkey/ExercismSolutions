class Queen {
    int row
    int column

    static validRange = 0..7
    
    Queen(int row, int column) {
        if (row !in validRange || column !in validRange) throw new IllegalArgumentException()
        this.row = row
        this.column = column
    }
}