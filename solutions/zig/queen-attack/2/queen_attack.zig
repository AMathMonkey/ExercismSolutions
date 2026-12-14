pub const Queen = struct {
    row: u3,
    col: u3,

    pub fn init(row: u3, col: u3) Queen {
        return .{ .row = row, .col = col };
    }

    pub fn canAttack(self: Queen, other: Queen) bool {
        const sameRow = self.row == other.row;
        const sameCol = self.col == other.col;
        return !(sameRow and sameCol) and (
            sameRow or sameCol or
            @abs(@as(i4, self.row) - @as(i4, other.row)) == @abs(@as(i4, self.col) - @as(i4, other.col))
        );
    }
};
