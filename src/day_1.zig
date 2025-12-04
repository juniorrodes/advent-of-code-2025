const std = @import("std");
const options = @import("config");
const read_file = @import("file-reader.zig").read_file;

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();

    const buffer = try read_file(arena.allocator());

    std.log.info("{s}", .{buffer});
}
