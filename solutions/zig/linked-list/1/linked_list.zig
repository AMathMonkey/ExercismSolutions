pub fn LinkedList(comptime T: type) type {
    return struct {
        const Self = @This();
        pub const Node = struct {
            prev: ?*Node = null,
            next: ?*Node = null,
            data: T,
        };

        first: ?*Node = null,
        last: ?*Node = null,
        len: usize = 0,

        fn addOnlyNode(self: *Self, node: *Node) void {
            self.first = node;
            self.last = node;
            self.len += 1; 
        }

        fn deleteOnlyNode(self: *Self) *Node {
            const temp = self.first.?;
            self.first = null;
            self.last = null;
            self.len = 0;
            return temp;
        }

        pub fn push(self: *Self, node: *Node) void {
            if (self.len == 0) self.addOnlyNode(node)
            else {
                self.last.?.next = node;
                node.prev = self.last;
                self.last = node;
                self.len += 1;
            }
        }

        pub fn pop(self: *Self) ?*Node {
            if (self.len == 0) return null;
            if (self.len == 1) return self.deleteOnlyNode();
            const temp = self.last.?;
            temp.prev.?.next = null;
            self.last = temp.prev;
            self.len -= 1;
            return temp;
        }

        pub fn shift(self: *Self) ?*Node {
            if (self.len == 0) return null;
            if (self.len == 1) return self.deleteOnlyNode();
            const temp = self.first.?;
            temp.next.?.prev = null;
            self.first = temp.next;
            self.len -= 1;
            return temp;
        }

        pub fn unshift(self: *Self, node: *Node) void {
            if (self.len == 0) self.addOnlyNode(node)
            else {
                self.first.?.prev = node;
                node.next = self.first;
                self.first = node;
                self.len += 1;
            }
        }

        pub fn delete(self: *Self, node: *Node) void {
            if (self.len == 0) return
            else if (self.first == node) {
                _ = self.shift();
                return;
            } else if (self.last == node) {
                _ = self.pop();
                return;
            } else {
                var temp = self.first.?;
                while (temp != self.last) : (temp = temp.next.?) {
                    if (temp == node) {
                        temp.next.?.prev = temp.prev;
                        temp.prev.?.next = temp.next;
                        self.len -= 1;
                        break;
                    }
                }
            }
        }
    };
}
