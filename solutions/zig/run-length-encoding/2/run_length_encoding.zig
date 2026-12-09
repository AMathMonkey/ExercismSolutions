const std = @import("std");
const fmt = std.fmt;
const ascii = std.ascii;
const StringBuilder = std.ArrayList(u8);
const FBA = std.heap.FixedBufferAllocator;

const MAX_DIGITS = 2;

fn writeRun(sb: *StringBuilder, run: u8, char: u8) void {
    if (run == 0) return;
    if (run > 1) {
        var numBuf: [MAX_DIGITS]u8 = undefined;
        const numStr = fmt.bufPrint(&numBuf, "{d}", .{run}) catch return;
        sb.appendSliceAssumeCapacity(numStr);
    }
    sb.appendAssumeCapacity(char);
}

pub fn encode(buffer: []u8, string: []const u8) []u8 {
    var alloc = FBA.init(buffer);
    var result = StringBuilder.initCapacity(alloc.allocator(), buffer.len) catch return "";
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
    return result.items;
}

pub fn decode(buffer: []u8, string: []const u8) []u8 {
    var resultAlloc = FBA.init(buffer);
    var numBuf: [MAX_DIGITS]u8 = undefined;
    var numAlloc = FBA.init(&numBuf);
    var result = StringBuilder.initCapacity(resultAlloc.allocator(), buffer.len) catch return "";
    var numChars = StringBuilder.initCapacity(numAlloc.allocator(), MAX_DIGITS) catch return "";
    for (string) |c| {
        if (ascii.isAlphabetic(c) or c == ' ') {
            if (numChars.items.len == 0) result.appendAssumeCapacity(c)
            else {
                const int = fmt.parseInt(u8, numChars.items, 10) catch 0;
                numChars.deinit();
                numChars = StringBuilder.initCapacity(numAlloc.allocator(), MAX_DIGITS) catch return "";
                result.appendNTimesAssumeCapacity(c, int);
            }
        } else numChars.appendAssumeCapacity(c);
    }
    return result.items;
}
