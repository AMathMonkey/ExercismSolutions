const std = @import("std");
const fmt = std.fmt;
const ascii = std.ascii;
const io = std.io;

const MAX_DIGITS = 2;

fn writeRun(fbs: *io.FixedBufferStream([]u8), run: u8, char: u8) void {
    if (run == 0) return;
    if (run > 1) fbs.writer().print("{d}", .{run}) catch unreachable;
    fbs.writer().writeByte(char) catch unreachable;
}

pub fn encode(buffer: []u8, string: []const u8) []u8 {
    var fbs = io.fixedBufferStream(buffer);
    var run: u8 = 0;
    var prev: u8 = '?';
    for (string) |c| {
        if (c == prev) {
            run += 1;
        } else {
            writeRun(&fbs, run, prev);
            prev = c;
            run = 1;
        }
    }
    writeRun(&fbs, run, prev);
    return fbs.getWritten();
}

pub fn decode(buffer: []u8, string: []const u8) []u8 {
    var resultFBS = io.fixedBufferStream(buffer);
    var numBuf: [MAX_DIGITS]u8 = undefined;
    var numFBS = io.fixedBufferStream(&numBuf);
    for (string) |c| {
        if (ascii.isAlphabetic(c) or c == ' ') {
            if (numFBS.getPos() catch unreachable == 0) resultFBS.writer().writeByte(c) catch unreachable
            else {
                const int = fmt.parseInt(u8, numFBS.getWritten(), 10) catch unreachable;
                numFBS.reset();
                resultFBS.writer().writeByteNTimes(c, int) catch unreachable;
            }
        } else numFBS.writer().writeByte(c) catch unreachable;
    }
    return resultFBS.getWritten();
}
