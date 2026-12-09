function countmines(arr, rows, cols, i, j)
    sum([
        i > 1 && j > 1 && arr[i - 1][j - 1] == '*',
        i > 1 && arr[i - 1][j] == '*',
        i > 1 && j < cols && arr[i - 1][j + 1] == '*',
        j > 1 && arr[i][j - 1] == '*',
        j < cols && arr[i][j + 1] == '*',
        i < rows && j > 1 && arr[i + 1][j - 1] == '*',
        i < rows && arr[i + 1][j] == '*',
        i < rows && j < cols && arr[i + 1][j + 1] == '*',
    ])
end

function annotate(arr)
    arr == [] && return arr
    rows = length(arr)
    cols = length(arr[1])
    res = fill('*', rows, cols)
    for i in 1:rows
        for j in 1:cols
            arr[i][j] == '*' && continue
            c = countmines(arr, rows, cols, i, j)
            res[i, j] = c == 0 ? ' ' : '0' + c
        end
    end
    join.(eachrow(res))
end
