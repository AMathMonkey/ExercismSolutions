fn subUnlessOverflow(a: usize, b: usize) ?usize {
    const result = @subWithOverflow(a, b);
    return if (result[1] == 1) null else result[0]; 
}

pub fn binarySearch(comptime T: type, target: T, items: []const T) ?usize {
    var left: usize = 0;
    var right: usize = subUnlessOverflow(items.len, 1) orelse return null;
    while (left <= right) {
        const middle: usize = left + @divFloor(right - left, 2);
        if (items[middle] == target) return middle;
        if (items[middle] < target) left = middle + 1
        else if (items[middle] > target) {
          right = subUnlessOverflow(middle, 1) orelse return null;
        }
    } else return null;
}
