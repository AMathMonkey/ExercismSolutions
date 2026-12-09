module main

fn distance(a string, b string) !int {
    if a.len != b.len {
        return error('lengths must match!')
    }
    mut res := 0
    for i, c in a {
        if c != b[i] {
            res++
        } 
    }
    return res
}
