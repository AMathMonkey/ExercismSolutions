const std = @import("std");

pub fn convert(buffer: []u8, n: u32) []const u8 {
    var result = std.io.fixedBufferStream(buffer);
    const writer = result.writer();
    const f3 = n % 3 == 0;
    const f5 = n % 5 == 0;
    const f7 = n % 7 == 0;
    if (f3) writer.writeAll("Pling") catch unreachable;
    if (f5) writer.writeAll("Plang") catch unreachable;
    if (f7) writer.writeAll("Plong") catch unreachable;
    if (!f3 and !f5 and !f7) writer.print("{}", .{n}) catch unreachable;
    return result.getWritten();
}
