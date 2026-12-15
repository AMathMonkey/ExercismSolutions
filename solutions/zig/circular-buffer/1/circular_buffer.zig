pub const BufferError = error{BufferOverflow};

pub fn CircularBuffer(comptime T: type, comptime capacity: usize) type {
    return struct {
        buffer: [capacity]?T,
        start: usize,
        end: usize,
        
        const Self = @This();

        /// Initializes a CircularBuffer
        pub fn init() Self {
            var res: Self = undefined;
            res.clear();
            return res;
        }

        /// Discards all items in the buffer.
        pub fn clear(self: *Self) void {
            self.buffer = @splat(null);
            self.start = 0;
            self.end = 0;
        }

        /// Extracts the oldest item from the buffer.
        pub fn read(self: *Self) ?T {
            const res = self.buffer[self.start] orelse return null;
            self.buffer[self.start] = null;
            self.start = (self.start + 1) % capacity;
            return res;
        }

        fn writeOrOverwrite(self: *Self, item: T, do_overwrite: bool) BufferError!void {
            if (self.buffer[self.end] != null) {
                if (do_overwrite) self.start = (self.start + 1) % capacity
                else return error.BufferOverflow;
            }
            self.buffer[self.end] = item;
            self.end = (self.end + 1) % capacity;
        }

        /// Write `item` into the buffer.
        pub fn write(self: *Self, item: T) BufferError!void {
            return self.writeOrOverwrite(item, false);
        }

        /// Write `item` into the buffer, replacing the oldest item if necessary.
        pub fn overwrite(self: *Self, item: T) void {
            return self.writeOrOverwrite(item, true) catch unreachable;
        }
    };
}
