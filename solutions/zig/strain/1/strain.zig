const std = @import("std");
const mem = std.mem;

/// Returns the items of `list` for which `predicate` is true, in order.
/// Caller owns the returned memory.
pub fn keep(
    comptime T: type,
    allocator: mem.Allocator,
    list: []const T,
    comptime predicate: fn (T) bool,
) mem.Allocator.Error![]T {
    var res: std.ArrayList(T) = .empty;
    errdefer res.clearAndFree(allocator);
    for (list) |elem| {
        if (predicate(elem)) try res.append(allocator, elem);
    }
    return res.toOwnedSlice(allocator);
}

/// Returns the items of `list` for which `predicate` is false, in order.
/// Caller owns the returned memory.
pub fn discard(
    comptime T: type,
    allocator: mem.Allocator,
    list: []const T,
    comptime predicate: fn (T) bool,
) mem.Allocator.Error![]T {
    const Negated = struct {
        fn call(elem: T) bool {
            return !predicate(elem);
        }
    };
    return keep(T, allocator, list, Negated.call);
}
