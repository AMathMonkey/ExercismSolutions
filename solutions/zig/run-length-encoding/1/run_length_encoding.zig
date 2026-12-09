const std = @import("std");
const fmt = std.fmt;
const ascii = std.ascii;
const ArrayList = std.ArrayList;

fn writeRun(list: *ArrayList(u8), run: u8, char: u8) void {
    if (run == 0) return;
    if (run > 1) {
        var numBuf: [6]u8 = undefined;
        const num = fmt.bufPrint(&numBuf, "{d}", .{run}) catch return;
        list.appendSlice(num) catch return;
    }
    list.append(char) catch return;
}

pub fn encode(buffer: []u8, string: []const u8) []u8 {
    var alloc = std.heap.FixedBufferAllocator.init(buffer);
    var result = std.ArrayList(u8).init(alloc.allocator());
    var run: u8 = 0;
    var prev: u8 = '?';
    for (string) |c| {
        if (c == prev) {
            run += 1;
        } else {
            writeRun(&result, run, prev);
            prev = c;
            run = 1;
        }
    }
    writeRun(&result, run, prev);
    return result.toOwnedSlice() catch return buffer;
}

pub fn decode(buffer: []u8, string: []const u8) []u8 {
    var alloc = std.heap.FixedBufferAllocator.init(buffer);
    var localBuf: [100]u8 = undefined;
    var allocLocal = std.heap.FixedBufferAllocator.init(&localBuf);
    var result = std.ArrayList(u8).init(alloc.allocator());
    var numChars = std.ArrayList(u8).init(allocLocal.allocator());
    for (string) |c| {
        if (ascii.isAlphabetic(c) or c == ' ') {
            if (numChars.items.len == 0) result.append(c) catch return buffer
            else {
                const intStr = numChars.toOwnedSlice() catch return buffer;
                const int = fmt.parseInt(u8, intStr, 10) catch return buffer;
                result.appendNTimes(c, int) catch return buffer;
                numChars = std.ArrayList(u8).init(allocLocal.allocator());
            }
        } else numChars.append(c) catch return buffer;
    }
    return result.toOwnedSlice() catch return buffer;
}
