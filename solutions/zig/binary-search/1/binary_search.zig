// Take a look at the tests, you might have to change the function arguments

pub fn binarySearch(comptime T: type, target: usize, items: []const T) ?usize {
    if (items.len == 0) return null;
    var left: usize = 0;
    var right: usize = items.len - 1;
    while (left <= right) {
        const middle: usize = left + @divFloor(right - left, 2);
        if (items[middle] == target) return middle;
        if (items[middle] < target) left = middle + 1
        else if (items[middle] > target) {
          if (middle == 0) return null else right = middle - 1;
        }
    } else return null;
}
