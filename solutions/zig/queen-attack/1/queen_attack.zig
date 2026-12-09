pub const QueenError = error {InitializationFailure};

pub const Queen = struct {
    row: i8,
    col: i8,
    pub fn init(row: i8, col: i8) QueenError!Queen {
        return if (row < 0 or row > 7 or col < 0 or col > 7) error.InitializationFailure
        else Queen {
            .row = row,
            .col = col,
        };
    }

    pub fn canAttack(self: Queen, other: Queen) QueenError!bool {
        return self.row == other.row or self.col == other.col or
          absDiff(self.row, other.row) == absDiff(self.col, other.col);
    }
};

fn absDiff(x: i8, y: i8) i8 {
    return if (x > y) x - y else y - x;
}