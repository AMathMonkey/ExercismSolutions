pub fn annotate(minefield: &[&str]) -> Vec<String> {
    let grid: Vec<&[u8]> = minefield.iter().map(|s| s.as_bytes()).collect();
    let rows = grid.len();
    let mut result = Vec::<String>::with_capacity(rows);
    if rows == 0 {
        return result;
    }
    let cols = grid[0].len();
    for i in 0..rows {
        let mut row = String::with_capacity(cols);
        for j in 0..cols {
            if grid[i][j] == b'*' {
                row.push('*');
            } else {
                let c = count_mines(&grid, i, j, rows, cols);
                if c > 0 {
                    row.push_str(&format!("{c}"));
                } else {
                    row.push(' ');
                }
            }
        }
        result.push(row);
    }
    result
}

fn count_mines(grid: &[&[u8]], i: usize, j: usize, rows: usize, cols: usize) -> usize {
    [
        i > 0 && j > 0 && grid[i - 1][j - 1] == b'*',
        i > 0 && grid[i - 1][j] == b'*',
        i > 0 && j + 1 < cols && grid[i - 1][j + 1] == b'*',
        j > 0 && grid[i][j - 1] == b'*',
        j + 1 < cols && grid[i][j + 1] == b'*',
        j > 0 && i + 1 < rows && grid[i + 1][j - 1] == b'*',
        i + 1 < rows && grid[i + 1][j] == b'*',
        i + 1 < rows && j + 1 < cols && grid[i + 1][j + 1] == b'*',
    ].into_iter().filter(|&b| b).count()
}
