package chessboard

type File []bool

type Chessboard map[string]File

// CountInFile returns how many squares are occupied in the chessboard,
// within the given file.
func CountInFile(cb Chessboard, file string) (res int) {
	for _, b := range cb[file] {
        if b {
            res++
        }
    }
    return
}

// CountInRank returns how many squares are occupied in the chessboard,
// within the given rank.
func CountInRank(cb Chessboard, rank int) (res int) {
    if rank < 1 || rank > 8 {
        return
    }
	for _, file := range cb {
        if file[rank - 1] {
            res++
        }
    }
    return
}

// CountAll should count how many squares are present in the chessboard.
func CountAll(cb Chessboard) (res int) {
	for _, file := range cb {
        for range file {
            res++
        }
    }
    return
}

// CountOccupied returns how many squares are occupied in the chessboard.
func CountOccupied(cb Chessboard) (res int) {
	for _, file := range cb {
        for _, b := range file {
            if b {
                res++
            }
        }
    }
    return
}
