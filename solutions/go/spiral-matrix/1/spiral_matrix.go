package spiralmatrix

const (
    up = iota
    down
    left
    right
)

func advance(row int, col int, dir int) (int, int) {
    switch dir {
        case up: return row - 1, col
        case down: return row + 1, col
        case left: return row, col - 1
        case right: return row, col + 1
        default: panic("Not a dir")
    }
}

func rotate(dir int) int {
    switch dir {
        case right: return down
        case down: return left
        case left: return up
        case up: return right
        default: panic("Not a dir")
    }
}

func SpiralMatrix(size int) [][]int {
    grid := make([][]int, 0)
    for i := 0; i < size; i++ {
        grid = append(grid, make([]int, size))
    }
	dir := right
    row := 0
    col := 0
    n := size * size
    for i := 1; i <= n; i++ {
        grid[row][col] = i
    	row1, col1 := advance(row, col, dir)
        if row1 < 0 || row1 == size || col1 < 0 || col1 == size || grid[row1][col1] != 0 {
            dir = rotate(dir)
            row, col = advance(row, col, dir)
        } else {
            row = row1
            col = col1
        }
    }
    return grid
}
