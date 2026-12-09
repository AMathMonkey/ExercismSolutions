const sub = @import("std").math.sub;

pub fn binarySearch(comptime T: type, target: T, items: []const T) ?usize {
    var left: usize = 0;
    var right: usize = sub(usize, items.len, 1) catch return null;
    while (left <= right) {
        const middle: usize = left + @divFloor(right - left, 2);
        if (items[middle] == target) return middle;
        if (items[middle] < target) left = middle + 1
        else right = sub(usize, middle, 1) catch return null;
    } else return null;
}
