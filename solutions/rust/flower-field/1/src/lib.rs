pub fn annotate(garden: &[&str]) -> Vec<String> {
    let grid: Vec<&[u8]> = garden.iter().map(|s| s.as_bytes()).collect();
    let rows = garden.len();
    let cols = if rows > 0 {garden[0].len()} else {0};
    let mut result = Vec::with_capacity(rows);
    for i in 0 .. rows {
        let mut row = String::with_capacity(cols);
        for j in 0 .. cols {
            if grid[i][j] == b'*' {
                row.push('*');
            } else {
                let count =
                    if i > 0 && grid[i - 1][j] == b'*' {1} else {0} +
                    if i < rows - 1 && grid[i + 1][j] == b'*' {1} else {0} +
                    if j > 0 && grid[i][j - 1] == b'*' {1} else {0} +
                    if j < cols - 1 && grid[i][j + 1] == b'*' {1} else {0} +
                    if i > 0 && j > 0 && grid[i - 1][j - 1] == b'*' {1} else {0} +
                    if i < rows - 1 && j > 0 && grid[i + 1][j - 1] == b'*' {1} else {0} +
                    if i > 0 && j < cols - 1 && grid[i - 1][j + 1] == b'*' {1} else {0} +
                    if i < rows - 1 && j < cols - 1 && grid[i + 1][j + 1] == b'*' {1} else {0};
                row.push(if count > 0 {char::from_digit(count, 10).unwrap()} else {' '});
            }
        }
        result.push(row);
    }
    result
}
