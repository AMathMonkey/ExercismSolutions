const std = @import("std");

var buffer: [1000]u8 = undefined;
var _allocator: std.heap.FixedBufferAllocator = .init(&buffer);
const allocator = _allocator.allocator();

pub const HighScores = struct {
    scores: []const i32,
    top3: [3]i32,
    top3len: usize,

    pub fn init(scores: []const i32) HighScores {
        var sorted = allocator.alloc(i32, scores.len) catch unreachable;
        defer allocator.free(sorted);
        @memcpy(sorted, scores);
        std.mem.sort(i32, sorted, {}, std.sort.desc(i32));
        const top3len = if (scores.len >= 3) 3 else scores.len;
        var top3: [3]i32 = undefined;
        @memcpy(top3[0..top3len], sorted[0..top3len]);
        return HighScores {.scores = scores, .top3 = top3, .top3len = top3len};
    }

    pub fn latest(self: *const HighScores) ?i32 {
        const len = self.scores.len;
        return if (len > 0) self.scores[len - 1] else null;
    }

    pub fn personalBest(self: *const HighScores) ?i32 {
        var max: ?i32 = null;
        for (self.scores) |i| {
            if (i > (max orelse 0)) max = i;
        }
        return max;
    }

    pub fn personalTopThree(self: *const HighScores) []const i32 {
        return self.top3[0..self.top3len];
    }
};
